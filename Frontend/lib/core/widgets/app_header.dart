
import 'package:marquetapage/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';
import '../theme/app.colors.dart';

class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onLogout;
  final VoidCallback? onBack;

  const AppHeader({
    super.key,
    required this.onLogout,
    this.onBack,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.background,
      elevation: 0,
      leading: onBack != null
          ? IconButton(
        onPressed: onBack,
        icon: const Icon(Icons.arrow_back),
        tooltip: 'Retour',
      )
          : null,
      title: Row(
        children: [
          const Icon(Icons.menu_book, size: 28),
          const SizedBox(width: 10),
          Flexible(
            child: Text(
              'MarqueTaPage',
              style: AppTextStyles.h2.copyWith(
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          onPressed: onLogout,
          icon: const Icon(Icons.logout),
          tooltip: 'Se déconnecter',
        ),
      ],
    );
  }
}
