import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_routes.dart';
import 'centre_aide_page.dart';

class ParametresPage extends StatefulWidget {
  const ParametresPage({super.key});
  @override
  State<ParametresPage> createState() => _ParametresPageState();
}

class _ParametresPageState extends State<ParametresPage> {
  bool _profilPublic = true;
  bool _localisationTempsReel = false;
  bool _alertesTrajet = true;
  bool _notifAnnonces = true;
  int _themeIndex = 0; // 0=Clair, 1=Sombre, 2=Auto

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray50,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              color: AppColors.white,
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
              child: Row(
                children: [
                  const Icon(Icons.menu, size: 22, color: AppColors.gray600),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text('UniRide',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary)),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: AppColors.gray100,
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(color: AppColors.gray200),
                    ),
                    child: const Text('UAC ▾',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.gray600)),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const Text('Paramètres',
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: AppColors.gray800)),
                  const SizedBox(height: 20),

                  // Section MON COMPTE
                  _SectionHeader(label: 'MON COMPTE'),
                  const SizedBox(height: 8),
                  _SettingsGroup(children: [
                    _NavItem(
                      icon: Icons.person_outline,
                      label: 'Profil utilisateur',
                      subtitle: 'Nom, email, numéro',
                      onTap: () => context.push(AppRoutes.profilDetail),
                    ),
                    _NavItem(
                      icon: Icons.credit_card_outlined,
                      label: 'Paiement',
                      subtitle: 'Méthodes enregistrées',
                      onTap: () => _showPaiementSheet(context),
                    ),
                    _NavItem(
                      icon: Icons.school_outlined,
                      label: 'Université',
                      subtitle: 'UAC - Abomey-Calavi',
                      onTap: () {},
                    ),
                  ]),
                  const SizedBox(height: 20),

                  // Section CONFIDENTIALITÉ
                  _SectionHeader(label: 'CONFIDENTIALITÉ'),
                  const SizedBox(height: 8),
                  _SettingsGroup(children: [
                    _ToggleItem(
                      icon: Icons.remove_red_eye_outlined,
                      label: 'Profil public',
                      value: _profilPublic,
                      onChanged: (v) => setState(() => _profilPublic = v),
                    ),
                    _ToggleItem(
                      icon: Icons.location_on_outlined,
                      label: 'Localisation en temps réel',
                      value: _localisationTempsReel,
                      onChanged: (v) =>
                          setState(() => _localisationTempsReel = v),
                    ),
                  ]),
                  const SizedBox(height: 20),

                  // Section THÈME
                  _SectionHeader(label: 'THÈME'),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.gray200, width: 0.5),
                    ),
                    child: Row(
                      children: [
                        _ThemeChip(
                          icon: Icons.wb_sunny_outlined,
                          label: 'Clair',
                          active: _themeIndex == 0,
                          onTap: () => setState(() => _themeIndex = 0),
                        ),
                        const SizedBox(width: 8),
                        _ThemeChip(
                          icon: Icons.nightlight_outlined,
                          label: 'Sombre',
                          active: _themeIndex == 1,
                          onTap: () => setState(() => _themeIndex = 1),
                        ),
                        const SizedBox(width: 8),
                        _ThemeChip(
                          icon: Icons.settings_brightness_outlined,
                          label: 'Auto',
                          active: _themeIndex == 2,
                          onTap: () => setState(() => _themeIndex = 2),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Section NOTIFICATIONS
                  _SectionHeader(label: 'NOTIFICATIONS'),
                  const SizedBox(height: 8),
                  _SettingsGroup(children: [
                    _ToggleItem(
                      icon: Icons.notifications_outlined,
                      label: 'Alertes de trajet',
                      value: _alertesTrajet,
                      onChanged: (v) => setState(() => _alertesTrajet = v),
                    ),
                    _ToggleItem(
                      icon: Icons.campaign_outlined,
                      label: 'Annonces campus',
                      value: _notifAnnonces,
                      onChanged: (v) => setState(() => _notifAnnonces = v),
                    ),
                  ]),
                  const SizedBox(height: 20),

                  // Aide
                  _SettingsGroup(children: [  
                    _NavItem(
                      icon: Icons.help_outline,
                      label: 'Centre d\'aide',
                      subtitle: 'FAQ, contact support',
                      onTap: () => context.push(AppRoutes.centreAide),
                      iconColor: AppColors.gray400,
                      textColor: AppColors.gray600,
                    ),
                  ]),
                  const SizedBox(height: 12),

                  // Déconnexion
                  _SettingsGroup(children: [
                    _NavItem(
                      icon: Icons.logout_outlined,
                      label: 'Se déconnecter',
                      onTap: () => context.go(AppRoutes.splash),
                      iconColor: AppColors.red,
                      textColor: AppColors.red,
                      showArrow: false,
                    ),
                  ]),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPaiementSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                      color: AppColors.gray200,
                      borderRadius: BorderRadius.circular(2))),
            ),
            const SizedBox(height: 16),
            const Text('Méthodes de paiement',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.gray800)),
            const SizedBox(height: 16),
            _PayMethod(label: 'MTN Mobile Money', icon: Icons.phone_android_outlined, active: true),
            const SizedBox(height: 8),
            _PayMethod(label: 'Moov Money', icon: Icons.phone_outlined, active: false),
            const SizedBox(height: 8),
            _PayMethod(label: 'Espèces', icon: Icons.payments_outlined, active: false),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _PayMethod extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool active;
  const _PayMethod({required this.label, required this.icon, required this.active});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: active ? AppColors.primaryLight : AppColors.gray50,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: active ? AppColors.primary : AppColors.gray200, width: active ? 1.5 : 0.5),
      ),
      child: Row(children: [
        Icon(icon, color: active ? AppColors.primary : AppColors.gray400, size: 20),
        const SizedBox(width: 12),
        Expanded(child: Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: active ? AppColors.primary : AppColors.gray600))),
        if (active) const Icon(Icons.check_circle, color: AppColors.primary, size: 18),
      ]),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String label;
  const _SectionHeader({required this.label});
  @override
  Widget build(BuildContext context) {
    return Text(label,
        style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: AppColors.gray400,
            letterSpacing: 0.5));
  }
}

class _SettingsGroup extends StatelessWidget {
  final List<Widget> children;
  const _SettingsGroup({required this.children});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gray200, width: 0.5),
      ),
      child: Column(
        children: children.asMap().entries.map((e) {
          final isLast = e.key == children.length - 1;
          return Column(
            children: [
              e.value,
              if (!isLast) const Divider(height: 0.5, color: AppColors.gray200, indent: 52),
            ],
          );
        }).toList(),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? textColor;
  final bool showArrow;

  const _NavItem({
    required this.icon,
    required this.label,
    this.subtitle,
    required this.onTap,
    this.iconColor,
    this.textColor,
    this.showArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 22, color: iconColor ?? AppColors.primary),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: textColor ?? AppColors.gray800)),
                  if (subtitle != null)
                    Text(subtitle!,
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.gray400)),
                ],
              ),
            ),
            if (showArrow)
              const Icon(Icons.chevron_right,
                  size: 20, color: AppColors.gray400),
          ],
        ),
      ),
    );
  }
}

class _ToggleItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Icon(icon, size: 22, color: AppColors.primary),
          const SizedBox(width: 14),
          Expanded(
            child: Text(label,
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.gray800)),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}

class _ThemeChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _ThemeChip(
      {required this.icon,
      required this.label,
      required this.active,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: active ? AppColors.primary : AppColors.gray50,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
                color: active ? AppColors.primary : AppColors.gray200),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon,
                  size: 16,
                  color: active ? Colors.white : AppColors.gray600),
              const SizedBox(width: 6),
              Text(label,
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: active ? Colors.white : AppColors.gray600)),
            ],
          ),
        ),
      ),
    );
  }
}
