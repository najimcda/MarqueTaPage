import 'package:marquetapage/features/borrowed/models/borrowed.dart';
import 'package:marquetapage/features/borrowed/services/borrowed_services.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final BorrowedService _service = BorrowedService();
  late Future<List<Borrowed>> _future;

  @override
  void initState() {
    super.initState();
    _future = _service.upcoming();
  }

  Future<void> _reload() async {
    setState(() => _future = _service.upcoming());
    await _future;
  }

  int _daysLeft(Borrowed b) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final due = DateTime(b.dueDate.year, b.dueDate.month, b.dueDate.day);
    return due.difference(today).inDays;
  }

  String _label(int d) {
    if (d < 0) return 'En retard de ${-d} jour${-d > 1 ? 's' : ''}';
    if (d == 0) return 'À rendre aujourd’hui';
    if (d == 1) return 'À rendre demain';
    return 'À rendre dans $d jours';
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Borrowed>>(
      future: _future,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snap.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                snap.error.toString().replaceFirst('Exception: ', ''),
                textAlign: TextAlign.center,
              ),
            ),
          );
        }
        final items = snap.data!;
        if (items.isEmpty) {
          return const Center(child: Text('Aucune échéance proche.'));
        }
        return RefreshIndicator(
          onRefresh: _reload,
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: items.length,
            itemBuilder: (context, i) {
              final b = items[i];
              final d = _daysLeft(b);
              final color = d < 0
                  ? Colors.red
                  : d <= 1
                  ? Colors.orange
                  : Colors.blueGrey;
              return Card(
                child: ListTile(
                  leading: Icon(
                    d < 0 ? Icons.error : Icons.notifications_active,
                    color: color,
                  ),
                  title: Text(b.title),
                  subtitle: Text('${b.author}\n${_label(d)}'),
                  isThreeLine: true,
                ),
              );
            },
          ),
        );
      },
    );
  }
}