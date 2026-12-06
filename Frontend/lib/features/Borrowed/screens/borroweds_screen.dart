mport 'package:flutter/material.dart';
import 'api.dart';
import 'models/borrowed.dart';
import 'services/borrowed_service.dart';

class BorrowedScreen extends StatefulWidget {
  const BorrowedScreen({super.key});
  @override
  State<BorrowedScreen> createState() => _BorrowedScreenState();
}

class _BorrowedScreenState extends State<BorrowedScreen> {
  late Future<List<Borrowed>> _future;

  @override
  void initState() {
    super.initState();
    _future = BorrowedService.getCollection();
  }

  void _reload() => setState(() => _future = BorrowedService.getCollection());

  void _snack(String message) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));

  String _date(DateTime d) => d.toIso8601String().substring(0, 10);

  Future<void> _giveBack(Borrowed b) async {
    try {
      await BorrowedService.giveBack(b.id);
      _snack('Livre rendu');
      _reload();
    } on ApiException catch (e) {
      _snack(e.message);
    }
  }

  Future<void> _openForm([Borrowed? existing]) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => _BorrowedForm(existing: existing),
    );
    if (saved == true) _reload();
  }

  void _showDetail(Borrowed b) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(b.title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Auteur : ${b.author}'),
            Text('Emprunté le : ${_date(b.borrowDate)}'),
            Text('À rendre le : ${_date(b.dueDate)}'),
            Text('Rendu le : ${b.returnDate == null ? 'pas encore' : _date(b.returnDate!)}'),
            Text('Statut : ${b.status}'),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Fermer')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Mes emprunts')),
    floatingActionButton: FloatingActionButton(
      onPressed: () => _openForm(),
      tooltip: 'Ajouter un emprunt',
      child: const Icon(Icons.add),
    ),
    body: FutureBuilder<List<Borrowed>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('${snapshot.error}'));
        }
        final items = snapshot.data!;
        if (items.isEmpty) {
          return const Center(child: Text('Aucun emprunt en cours'));
        }
        return RefreshIndicator(
          onRefresh: () async => _reload(),
          child: ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, i) {
              final b = items[i];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  onTap: () => _showDetail(b),
                  leading: Icon(b.isLate ? Icons.warning_amber : Icons.menu_book,
                      color: b.isLate ? Colors.red : null),
                  title: Text(b.title),
                  subtitle: Text('${b.author}\nÀ rendre le ${_date(b.dueDate)}'
                      '${b.isLate ? '  (en retard)' : ''}'),
                  isThreeLine: true,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Modifier',
                        icon: const Icon(Icons.edit),
                        onPressed: () => _openForm(b),
                      ),
                      IconButton(
                        tooltip: 'Marquer comme rendu',
                        icon: const Icon(Icons.assignment_turned_in),
                        onPressed: () => _giveBack(b),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    ),
  );
}

class _BorrowedForm extends StatefulWidget {
  final Borrowed? existing;
  const _BorrowedForm({this.existing});
  @override
  State<_BorrowedForm> createState() => _BorrowedFormState();
}

class _BorrowedFormState extends State<_BorrowedForm> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _author;
  late DateTime _borrowDate;
  late DateTime _dueDate;
  String? _error;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _title = TextEditingController(text: e?.title ?? '');
    _author = TextEditingController(text: e?.author ?? '');
    _borrowDate = e?.borrowDate ?? DateTime.now();
    _dueDate = e?.dueDate ?? DateTime.now().add(const Duration(days: 14));
  }

  @override
  void dispose() {
    _title.dispose();
    _author.dispose();
    super.dispose();
  }

  String _date(DateTime d) => d.toIso8601String().substring(0, 10);

  Future<void> _pick(bool isBorrow) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isBorrow ? _borrowDate : _dueDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => isBorrow ? _borrowDate = picked : _dueDate = picked);
    }
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    if (_dueDate.isBefore(_borrowDate)) {
      setState(() => _error = 'La date de retour précède la date d\'emprunt');
      return;
    }
    setState(() { _loading = true; _error = null; });
    try {
      final existing = widget.existing;
      if (existing == null) {
        await BorrowedService.create(
            title: _title.text.trim(), author: _author.text.trim(),
            borrowDate: _borrowDate, dueDate: _dueDate);
      } else {
        await BorrowedService.update(existing.id,
            title: _title.text.trim(), author: _author.text.trim(),
            borrowDate: _borrowDate, dueDate: _dueDate);
      }
      if (mounted) Navigator.pop(context, true);
    } on ApiException catch (e) {
      setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  String? _required(String? v) => (v == null || v.trim().isEmpty) ? 'Obligatoire' : null;

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.existing == null ? 'Nouvel emprunt' : 'Modifier l\'emprunt'),
    content: Form(
      key: _form,
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(controller: _title, validator: _required,
                decoration: const InputDecoration(labelText: 'Titre')),
            TextFormField(controller: _author, validator: _required,
                decoration: const InputDecoration(labelText: 'Auteur')),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Date d\'emprunt'),
              subtitle: Text(_date(_borrowDate)),
              trailing: const Icon(Icons.calendar_today),
              onTap: () => _pick(true),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Retour prévu'),
              subtitle: Text(_date(_dueDate)),
              trailing: const Icon(Icons.calendar_today),
              onTap: () => _pick(false),
            ),
            if (_error != null)
              Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ],
        ),
      ),
    ),
    actions: [
      TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Annuler')),
      FilledButton(onPressed: _loading ? null : _save, child: const Text('Enregistrer')),
    ],
  );
}
