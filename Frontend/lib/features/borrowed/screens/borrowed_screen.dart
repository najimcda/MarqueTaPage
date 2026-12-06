import 'package:material_ui/material_ui.dart';
import 'package:marquetapage/features/borrowed/models/borrowed.dart';
import 'package:marquetapage/features/borrowed/services/borrowed_services.dart';
import 'package:marquetapage/core/theme/app.colors.dart';

String _date(DateTime d) => d.toIso8601String().substring(0, 10);

class BorrowedScreen extends StatefulWidget {
  const BorrowedScreen({super.key});

  @override
  State<BorrowedScreen> createState() => _BorrowedScreenState();
}

class _BorrowedScreenState extends State<BorrowedScreen> {
  final BorrowedService _service = BorrowedService();

  late Future<List<Borrowed>> _future;

  @override
  void initState() {
    super.initState();
    _future = _service.getCollection();
  }

  void _reload() {
    setState(() {
      _future = _service.getCollection();
    });
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  String _errorMessage(Object e) =>
      e.toString().replaceFirst('Exception: ', '');

  Future<void> _giveBack(Borrowed b) async {
    try {
      await _service.giveBack(b.id);

      if (!mounted) return;

      _snack('Livre rendu');
      _reload();
    } catch (e) {
      if (!mounted) return;
      _snack(_errorMessage(e));
    }
  }

  Future<void> _openForm([Borrowed? existing]) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => _BorrowedForm(existing: existing),
    );

    if (saved == true && mounted) {
      _reload();
    }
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
            Text(
              'Rendu le : ${b.returnDate == null ? 'pas encore' : _date(b.returnDate!)}',
            ),
            Text('Statut : ${b.status}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Aucun emprunt en cours'),
          const SizedBox(height: 12)
        ],
      ),
    );
  }

  Widget _card(Borrowed b) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      child: ListTile(
        onTap: () => _showDetail(b),
        leading: Icon(
          b.isLate ? Icons.warning_amber : Icons.menu_book,
          color: b.isLate ? Colors.red : null,
        ),
        title: Text(b.title),
        subtitle: Text(
          '${b.author}\nÀ rendre le ${_date(b.dueDate)}'
              '${b.isLate ? ' (en retard)' : ''}',
        ),
        isThreeLine: true,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'Modifier',
              icon: const Icon(Icons.edit),
              onPressed: b.isReturned ? null : () => _openForm(b),
            ),
            IconButton(
              tooltip: 'Marquer comme rendu',
              icon: const Icon(Icons.assignment_turned_in),
              onPressed: b.isReturned ? null : () => _giveBack(b),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(),
        icon: const Icon(Icons.add),
        label: const Text('Nouvel emprunt'),
        backgroundColor: AppColors.coral,
        foregroundColor: AppColors.background,
      ),
      body: FutureBuilder<List<Borrowed>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(_errorMessage(snapshot.error!)),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: _reload,
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            );
          }

          final items = snapshot.data ?? [];

          if (items.isEmpty) {
            return _emptyState();
          }

          return RefreshIndicator(
            onRefresh: () async {
              final future = _service.getCollection();

              setState(() {
                _future = future;
              });

              try {
                await future;
              } catch (_) {
                // FutureBuilder affichera l'erreur.
              }
            },
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, i) => _card(items[i]),
            ),
          );
        },
      ),
    );
  }
}

class _BorrowedForm extends StatefulWidget {
  final Borrowed? existing;

  const _BorrowedForm({this.existing});

  @override
  State<_BorrowedForm> createState() => _BorrowedFormState();
}

class _BorrowedFormState extends State<_BorrowedForm> {
  final _form = GlobalKey<FormState>();

  final BorrowedService _service = BorrowedService();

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
    _dueDate = e?.dueDate ??
        DateTime.now().add(const Duration(days: 14));
  }

  @override
  void dispose() {
    _title.dispose();
    _author.dispose();
    super.dispose();
  }

  Future<void> _pick(bool isBorrow) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isBorrow ? _borrowDate : _dueDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        if (isBorrow) {
          _borrowDate = picked;
        } else {
          _dueDate = picked;
        }
      });
    }
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;

    if (_dueDate.isBefore(_borrowDate)) {
      setState(() {
        _error = 'La date de retour précède la date d’emprunt.';
      });
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final existing = widget.existing;

      final borrowed = Borrowed(
        id: existing?.id ?? 0,
        title: _title.text.trim(),
        author: _author.text.trim(),
        borrowDate: _borrowDate,
        dueDate: _dueDate,
        returnDate: existing?.returnDate,
        status: existing?.status ?? 'borrowed',
      );

      if (existing == null) {
        await _service.create(borrowed);
      } else {
        await _service.update(borrowed);
      }

      if (mounted) {
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString().replaceFirst('Exception: ', '');
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  String? _required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Obligatoire';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.existing == null
            ? 'Nouvel emprunt'
            : 'Modifier l’emprunt',
      ),
      content: Form(
        key: _form,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _title,
                validator: _required,
                decoration: const InputDecoration(
                  labelText: 'Titre',
                ),
              ),
              TextFormField(
                controller: _author,
                validator: _required,
                decoration: const InputDecoration(
                  labelText: 'Auteur',
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Date d’emprunt'),
                subtitle: Text(_date(_borrowDate)),
                trailing: const Icon(Icons.calendar_today),
                onTap: _loading ? null : () => _pick(true),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Retour prévu'),
                subtitle: Text(_date(_dueDate)),
                trailing: const Icon(Icons.calendar_today),
                onTap: _loading ? null : () => _pick(false),
              ),
              if (_error != null)
                Text(
                  _error!,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _loading
              ? null
              : () => Navigator.pop(context, false),
          child: const Text('Annuler'),
        ),
        FilledButton(
          onPressed: _loading ? null : _save,
          child: _loading
              ? const SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
            ),
          )
              : const Text('Enregistrer'),
        ),
      ],
    );
  }
}
