import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';

class MainLayout extends StatelessWidget {
  final Widget child;
  final int currentIndex;
  final Widget? floatingActionButton;

  const MainLayout(
      {super.key,
      required this.child,
      required this.currentIndex,
      this.floatingActionButton});

  void _onNavTap(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go(AppRoutes.home);
        break;
      case 1:
        context.go(AppRoutes.carte);
        break;
      case 2:
        context.go(AppRoutes.trajets);
        break;
      case 3:
        context.go(AppRoutes.infos);
        break;
      case 4:
        context.go(AppRoutes.bibliotheque);
        break;
      case 5:
        context.go(AppRoutes.profil);
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.white,
          border: Border(top: BorderSide(color: AppColors.gray200, width: 0.5)),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _NavItem(
                    icon: Icons.home_outlined,
                    label: 'Accueil',
                    index: 0,
                    current: currentIndex,
                    onTap: (i) => _onNavTap(context, i)),
                _NavItem(
                    icon: Icons.map_outlined,
                    label: 'Carte',
                    index: 1,
                    current: currentIndex,
                    onTap: (i) => _onNavTap(context, i)),
                _NavItem(
                    icon: Icons.directions_bus_outlined,
                    label: 'Trajets',
                    index: 2,
                    current: currentIndex,
                    onTap: (i) => _onNavTap(context, i)),
                _NavItem(
                    icon: Icons.info_outline,
                    label: 'Infos',
                    index: 3,
                    current: currentIndex,
                    onTap: (i) => _onNavTap(context, i)),
                _NavItem(
                    icon: Icons.menu_book_outlined,
                    label: 'Bibliothèque',
                    index: 4,
                    current: currentIndex,
                    onTap: (i) => _onNavTap(context, i)),
                _NavItem(
                    icon: Icons.person_outline,
                    label: 'Profil',
                    index: 5,
                    current: currentIndex,
                    onTap: (i) => _onNavTap(context, i)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index;
  final int current;
  final ValueChanged<int> onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.index,
    required this.current,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isActive = index == current;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isActive)
            Container(
              width: 44,
              height: 28,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, size: 18, color: AppColors.white),
            )
          else
            Icon(icon, size: 22, color: AppColors.gray400),
          const SizedBox(height: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w500,
              color: isActive ? AppColors.primary : AppColors.gray400,
            ),
          ),
        ],
      ),
    );
  }
}
