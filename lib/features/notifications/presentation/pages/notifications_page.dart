import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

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
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.primary)),
                  ),
                  const Text('UAC ▼', style: TextStyle(fontSize: 12, color: AppColors.gray400)),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Notifications',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.gray800)),
                      GestureDetector(
                        onTap: () {},
                        child: const Text('Tout marquer lu',
                            style: TextStyle(fontSize: 13, color: AppColors.primary, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const _SectionLabel(label: "AUJOURD'HUI"),
                  const SizedBox(height: 8),
                  _NotifItem(
                    icon: Icons.directions_bus_outlined,
                    iconBg: AppColors.greenLight,
                    iconColor: AppColors.green,
                    title: 'Trajet confirmé',
                    body: 'Votre conducteur Kodjo arrivera dans 5 minutes pour le trajet vers l\'UAC.',
                    time: '10:45',
                    accentColor: AppColors.green,
                    isRead: false,
                  ),
                  const SizedBox(height: 8),
                  _NotifItem(
                    icon: Icons.account_balance_wallet_outlined,
                    iconBg: AppColors.primaryLight,
                    iconColor: AppColors.primary,
                    title: 'Rechargement réussi',
                    body: 'Votre portefeuille UniRide a été crédité de 2,000 FCFA via MTN MoMo.',
                    time: '08:30',
                    accentColor: AppColors.primary,
                    isRead: false,
                  ),
                  const SizedBox(height: 16),
                  const _SectionLabel(label: 'HIER'),
                  const SizedBox(height: 8),
                  _NotifItem(
                    icon: Icons.star_outline,
                    iconBg: AppColors.orangeLight,
                    iconColor: AppColors.orange,
                    title: 'Évaluez votre trajet',
                    body: 'Comment s\'est passé votre trajet avec Amindine hier après-midi ?',
                    time: '17:15',
                    accentColor: AppColors.orange,
                    isRead: true,
                  ),
                  const SizedBox(height: 8),
                  _NotifItem(
                    icon: Icons.cancel_outlined,
                    iconBg: const Color(0xFFFEE2E2),
                    iconColor: AppColors.red,
                    title: 'Trajet annulé',
                    body: 'Désolé, votre trajet de 15:00 a été annulé par le conducteur. Aucun frais n\'a été appliqué.',
                    time: '14:20',
                    accentColor: AppColors.red,
                    isRead: true,
                  ),
                  const SizedBox(height: 8),
                  _NotifItem(
                    icon: Icons.school_outlined,
                    iconBg: AppColors.primaryLight,
                    iconColor: AppColors.primary,
                    title: 'Mise à jour Campus',
                    body: 'De nouveaux points de ramassage sont disponibles près de l\'entrée Nord du campus.',
                    time: '09:00',
                    accentColor: AppColors.primary,
                    isRead: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});
  @override
  Widget build(BuildContext context) {
    return Text(label,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.gray400, letterSpacing: 0.5));
  }
}

class _NotifItem extends StatelessWidget {
  final IconData icon;
  final Color iconBg, iconColor, accentColor;
  final String title, body, time;
  final bool isRead;

  const _NotifItem({
    required this.icon, required this.iconBg, required this.iconColor,
    required this.title, required this.body, required this.time,
    required this.accentColor, required this.isRead,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(0, 12, 14, 12),
      decoration: BoxDecoration(
        color: isRead ? AppColors.white : AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: accentColor, width: 3)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6)],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(width: 12),
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, size: 20, color: iconColor),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(title,
                          style: TextStyle(fontSize: 13, fontWeight: isRead ? FontWeight.w600 : FontWeight.w700, color: AppColors.gray800)),
                    ),
                    Text(time, style: const TextStyle(fontSize: 11, color: AppColors.gray400)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(body, style: const TextStyle(fontSize: 12, color: AppColors.gray600, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
