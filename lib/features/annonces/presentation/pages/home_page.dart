import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../shared/layouts/main_layout.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 0,
      child: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildTopNav(context)),
            SliverToBoxAdapter(child: _buildHeroCard(context)),
            SliverToBoxAdapter(child: _buildQuickActions(context)),
            SliverToBoxAdapter(child: _buildInfosSection(context)),
            SliverToBoxAdapter(child: _buildTrajetsSection(context)),
            const SliverToBoxAdapter(child: SizedBox(height: 16)),
          ],
        ),
      ),
    );
  }

  Widget _buildTopNav(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(50)),
            child: const Row(
              children: [
                Icon(Icons.location_on, size: 14, color: Colors.white),
                SizedBox(width: 4),
                Text('UAC ▾',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: () => context.go(AppRoutes.notifications),
                child: Stack(
                  children: [
                    const Icon(Icons.notifications_outlined,
                        size: 24, color: AppColors.gray600),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Container(
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: AppColors.red,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              const Text('UniRide',
                  style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 18,
                      fontWeight: FontWeight.w700)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeroCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gray200, width: 0.5),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Bonjour Koffi 👋',
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.gray800)),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                          color: AppColors.gray100,
                          borderRadius: BorderRadius.circular(50)),
                      child: const Text('FASEG · L2 · Godomey',
                          style: TextStyle(
                              fontSize: 11,
                              color: AppColors.gray600,
                              fontWeight: FontWeight.w500)),
                    ),
                  ],
                ),
              ),
              Stack(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primary, width: 2),
                    ),
                    child: const Center(
                      child: Text('K',
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary)),
                    ),
                  ),
                  Positioned(
                    bottom: 1,
                    right: 1,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: AppColors.green,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () => context.go(AppRoutes.trajets),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(
                color: AppColors.orange,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('3 trajets ce matin →',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w600)),
                  Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    final actions = [
      {'icon': Icons.map_outlined, 'label': 'Carte', 'route': AppRoutes.carte},
      {
        'icon': Icons.directions_bus_outlined,
        'label': 'Trajets',
        'route': AppRoutes.trajets
      },
      {
        'icon': Icons.school_outlined,
        'label': 'Aînés',
        'route': AppRoutes.aines
      },
      {
        'icon': Icons.menu_book_outlined,
        'label': 'Bibliothèque',
        'route': AppRoutes.bibliotheque
      },
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: actions.map((a) {
          return GestureDetector(
            onTap: () => context.go(a['route'] as String),
            child: Column(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(14)),
                  child: Icon(a['icon'] as IconData,
                      color: Colors.white, size: 24),
                ),
                const SizedBox(height: 6),
                Text(a['label'] as String,
                    style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.gray600,
                        fontWeight: FontWeight.w500)),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildInfosSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text('Infos de ta faculté',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.gray800)),
        ),
        SizedBox(
          height: 140,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _AnnonceCard(
                icon: Icons.campaign_outlined,
                iconColor: AppColors.green,
                iconBg: AppColors.greenLight,
                tag: 'AVIS URGENT',
                tagColor: AppColors.green,
                text:
                    'Report de l\'examen de Macroéconomie L2 pour le Lundi 15 Mai à 08h00.',
                time: 'Il y a 2h',
                onTap: () => context.push(AppRoutes.infosCampus),
              ),
              const SizedBox(width: 10),
              _AnnonceCard(
                icon: Icons.calendar_today_outlined,
                iconColor: AppColors.primary,
                iconBg: AppColors.primaryLight,
                tag: 'ÉVÉNEMENT',
                tagColor: AppColors.primary,
                text: 'Conférence Numérique à l\'EPAC.',
                time: 'Demain',
                onTap: () => context.push(AppRoutes.infosCampus),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTrajetsSection(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Trajets proches',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.gray800)),
              GestureDetector(
                onTap: () => context.go(AppRoutes.trajets),
                child: const Text('Voir tout',
                    style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
        _TrajetCard(
          name: 'Marius T.',
          vehicle: 'Toyota Corolla · Gris',
          places: 2,
          depart: 'Carrefour Godomey',
          destination: 'Entrée Principale UAC',
          heure: '07:30',
          onReserver: () => context.go(AppRoutes.trajets),
        ),
      ],
    );
  }
}

class _AnnonceCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor, iconBg, tagColor;
  final String tag, text, time;
  final VoidCallback onTap;

  const _AnnonceCard({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.tagColor,
    required this.tag,
    required this.text,
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 220,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.gray200, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                      color: iconBg, borderRadius: BorderRadius.circular(8)),
                  child: Icon(icon, size: 16, color: iconColor),
                ),
                const SizedBox(width: 8),
                Text(tag,
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: tagColor)),
              ],
            ),
            const SizedBox(height: 8),
            Text(text,
                style: const TextStyle(
                    fontSize: 12, color: AppColors.gray800, height: 1.4),
                maxLines: 3,
                overflow: TextOverflow.ellipsis),
            const Spacer(),
            Text(time,
                style: const TextStyle(fontSize: 11, color: AppColors.gray400)),
          ],
        ),
      ),
    );
  }
}

class _TrajetCard extends StatelessWidget {
  final String name, vehicle, depart, destination, heure;
  final int places;
  final VoidCallback onReserver;

  const _TrajetCard({
    required this.name,
    required this.vehicle,
    required this.places,
    required this.depart,
    required this.destination,
    required this.heure,
    required this.onReserver,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gray200, width: 0.5),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                    color: AppColors.gray100, shape: BoxShape.circle),
                child: const Icon(Icons.person_outline,
                    color: AppColors.gray400, size: 18),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name,
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.gray800)),
                    Text(vehicle,
                        style: const TextStyle(
                            fontSize: 11, color: AppColors.gray400)),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                    color: AppColors.greenLight,
                    borderRadius: BorderRadius.circular(50)),
                child: Text('$places places',
                    style: const TextStyle(
                        color: AppColors.green,
                        fontSize: 11,
                        fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                          border:
                              Border.all(color: AppColors.primary, width: 2),
                          shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Départ',
                            style: TextStyle(
                                fontSize: 10, color: AppColors.gray400)),
                        Text(depart,
                            style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.gray800)),
                      ],
                    ),
                  ],
                ),
                Container(
                    width: 1,
                    height: 12,
                    color: AppColors.gray200,
                    margin: const EdgeInsets.only(left: 3.5)),
                Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                          border: Border.all(color: AppColors.red, width: 2),
                          shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Destination',
                            style: TextStyle(
                                fontSize: 10, color: AppColors.gray400)),
                        Text(destination,
                            style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.gray800)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Départ à',
                      style: TextStyle(fontSize: 10, color: AppColors.gray400)),
                  Text(heure,
                      style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary)),
                ],
              ),
              ElevatedButton(
                onPressed: onReserver,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50)),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  elevation: 0,
                  textStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Outfit'),
                ),
                child: const Text('Réserver'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
