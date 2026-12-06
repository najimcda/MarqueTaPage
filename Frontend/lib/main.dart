import 'package:marquetapage/core/widgets/main_navigation_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Marque ta Page',
      theme: AppTheme.light,
      home: const MainNavigationScreen(),
    );
  }
}