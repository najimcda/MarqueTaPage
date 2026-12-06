import 'package:marquetapage/core/theme/app.colors.dart';
import 'package:marquetapage/features/auth/screens/login_screen.dart';
import 'package:material_ui/material_ui.dart';
import  '../../features/borrowed/screens/borrowed_screen.dart';
import '../../features/books/screens/book_list_screen.dart';
import '../../features/notifications/screens/notifications_screen.dart';
import '../../features/auth/services/auth_service.dart';
import 'app_header.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() =>
      _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  late final List<Widget> _pages = [
    BookListScreen(
      onOpenAlerts: () => setState(() => _selectedIndex = 2),
    ),
    const BorrowedScreen(),
    const NotificationsScreen(),
  ];

  final List<String> _titles = [
    'Ma collection',
    'Mes emprunts',
    'Notifications',
  ];

  Future<void> _logout() async {
    await AuthService().logout();

    if (!mounted) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppHeader(onLogout: _logout),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 700;

          if (isDesktop) {
            return Row(
              children: [
                NavigationRail(
                  backgroundColor: AppColors.yellow,
                  indicatorColor: AppColors.primary,
                  selectedIndex: _selectedIndex,
                  onDestinationSelected: (index) {
                    setState(() {
                      _selectedIndex = index;
                    });
                  },
                  labelType: NavigationRailLabelType.all,
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.library_books_outlined),
                      selectedIcon: Icon(Icons.library_books),
                      label: Text('Collection'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.swap_horiz),
                      label: Text('Emprunts'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.notifications_outlined),
                      label: Text('Notifications'),
                    ),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Text(
                          _titles[_selectedIndex],
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ),
                      Expanded(
                        child: _pages[_selectedIndex],
                      ),
                    ],
                  ),
                ),
              ],
            );
          }

          return _pages[_selectedIndex];
        },
      ),
      bottomNavigationBar: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = MediaQuery.of(context).size.width >= 700;

          if (isDesktop) {
            return const SizedBox.shrink();
          }

          return NavigationBar(
            backgroundColor: AppColors.yellow,
            indicatorColor: AppColors.primary,
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.library_books_outlined),
                selectedIcon: Icon(Icons.library_books),
                label: 'Collection',
              ),
              NavigationDestination(
                icon: Icon(Icons.swap_horiz),
                label: 'Emprunts',
              ),
              NavigationDestination(
                icon: Icon(Icons.notifications_outlined),
                label: 'Notifications',
              ),
            ],
          );
        },
      ),
    );
  }
}