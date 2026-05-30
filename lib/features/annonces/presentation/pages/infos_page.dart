import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../shared/layouts/main_layout.dart';

class InfosPage extends StatefulWidget {
  const InfosPage({super.key});

  @override
  State<InfosPage> createState() => _InfosPageState();
}

class _InfosPageState extends State<InfosPage> {
  int _activeFilter = 0;
  final _filters = ['Tout', 'FASEG', 'FLASH', 'EPAC', 'FSA'];

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 3,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              color: AppColors.white,
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('UniRide', style: TextStyle(color: AppColors.primary, fontSize: 18, fontWeight: FontWeight.w700)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(50)),
                        child: const Text('UAC ▾', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text('Infos de ta faculté', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.gray800)),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(_filters.length, (i) {
                        final active = i == _activeFilter;
                        return GestureDetector(
                          onTap: () => setState(() => _activeFilter = i),
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              color: active ? AppColors.primary : AppColors.white,
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(color: active ? AppColors.primary : AppColors.gray200),
                            ),
                            child: Text(_filters[i],
                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: active ? Colors.white : AppColors.gray600)),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _AnnonceItem(
                    iconBg: AppColors.greenLight,
                    iconColor: AppColors.green,
                    icon: Icons.campaign_outlined,
                    tag: 'AVIS URGENT',
                    tagColor: AppColors.green,
                    accentColor: AppColors.green,
                    text: 'Report de l\'examen de Macroéconomie L2 pour le Lundi 15 Mai à 08h00.',
                    time: 'Il y a 2h',
                  ),
                  const SizedBox(height: 10),
                  _AnnonceItem(
                    iconBg: AppColors.primaryLight,
                    iconColor: AppColors.primary,
                    icon: Icons.calendar_today_outlined,
                    tag: 'ÉVÉNEMENT',
                    tagColor: AppColors.primary,
                    accentColor: AppColors.primary,
                    text: 'Conférence Numérique à l\'EPAC. Inscrivez-vous avant le 14 mai.',
                    time: 'Demain',
                  ),
                  const SizedBox(height: 10),
                  _AnnonceItem(
                    iconBg: AppColors.orangeLight,
                    iconColor: AppColors.orange,
                    icon: Icons.info_outline,
                    tag: 'INFO',
                    tagColor: AppColors.orange,
                    accentColor: AppColors.orange,
                    text: 'Changement de salle pour le TD de Droit Civil. Salle B204 désormais.',
                    time: 'Il y a 5h',
                  ),
                  const SizedBox(height: 10),
                  _AnnonceItem(
                    iconBg: AppColors.greenLight,
                    iconColor: AppColors.green,
                    icon: Icons.campaign_outlined,
                    tag: 'AVIS',
                    tagColor: AppColors.green,
                    accentColor: AppColors.green,
                    text: 'Réunion de département FSA le vendredi 19 mai à 10h en salle A102.',
                    time: 'Il y a 1j',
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

class _AnnonceItem extends StatelessWidget {
  final Color iconBg, iconColor, tagColor, accentColor;
  final IconData icon;
  final String tag, text, time;

  const _AnnonceItem({
    required this.iconBg, required this.iconColor, required this.tagColor,
    required this.accentColor, required this.icon, required this.tag,
    required this.text, required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border(
          left: BorderSide(color: accentColor, width: 3),
          top: const BorderSide(color: AppColors.gray200, width: 0.5),
          right: const BorderSide(color: AppColors.gray200, width: 0.5),
          bottom: const BorderSide(color: AppColors.gray200, width: 0.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32, height: 32,
                decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(8)),
                child: Icon(icon, size: 16, color: iconColor),
              ),
              const SizedBox(width: 8),
              Text(tag, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: tagColor)),
            ],
          ),
          const SizedBox(height: 8),
          Text(text, style: const TextStyle(fontSize: 13, color: AppColors.gray800, height: 1.5)),
          const SizedBox(height: 8),
          Text(time, style: const TextStyle(fontSize: 11, color: AppColors.gray400)),
        ],
      ),
    );
  }
}
