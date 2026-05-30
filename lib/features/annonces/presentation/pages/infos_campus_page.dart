import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../shared/layouts/main_layout.dart';

class InfosCampusPage extends StatefulWidget {
  const InfosCampusPage({super.key});

  @override
  State<InfosCampusPage> createState() => _InfosCampusPageState();
}

class _InfosCampusPageState extends State<InfosCampusPage> {
  int _faculteIndex = 0;
  int _matiereIndex = 0;

  final List<String> _facultes = [
    'Tous',
    'FASEG',
    'FAST',
    'EPAC',
    'FLASH',
    'FSA',
  ];

  final List<String> _matieres = [
    'Économie',
    'Gestion',
    'Comptabilité',
    'Marketing',
  ];

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 3,

      /// FLOATING BUTTON
      floatingActionButton: SizedBox(
        width: 58,
        height: 58,
        child: FloatingActionButton(
          elevation: 2,
          backgroundColor: AppColors.primary,
          onPressed: () => context.push(AppRoutes.nouvelleAnnonce),
          child: const Icon(
            Icons.add,
            color: Colors.white,
            size: 28,
          ),
        ),
      ),

      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            /// HEADER
            Container(
              color: AppColors.white,
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 10),
              child: Column(
                children: [
                  /// TOP BAR
                  Row(
                    children: [
                      const Icon(
                        Icons.menu,
                        size: 22,
                        color: AppColors.gray600,
                      ),

                      const SizedBox(width: 10),

                      const Expanded(
                        child: Text(
                          'Infos campus',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ),

                      /// UAC BADGE
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.gray100,
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.school_outlined,
                              size: 14,
                              color: AppColors.primary,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'UAC ▾',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppColors.gray800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  /// FACULTES
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(_facultes.length, (index) {
                        final bool active = index == _faculteIndex;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _faculteIndex = index;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 9,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  active ? AppColors.primary : AppColors.white,
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(
                                color: active
                                    ? AppColors.primary
                                    : AppColors.gray200,
                              ),
                            ),
                            child: Text(
                              _facultes[index],
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color:
                                    active ? Colors.white : AppColors.gray600,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),

                  const SizedBox(height: 12),

                  /// MATIERES
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(_matieres.length, (index) {
                        final bool active = index == _matiereIndex;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _matiereIndex = index;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: active
                                  ? AppColors.primaryLight
                                  : AppColors.white,
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(
                                color: active
                                    ? AppColors.primary
                                    : AppColors.gray200,
                                width: active ? 1.4 : 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                if (active)
                                  const Padding(
                                    padding: EdgeInsets.only(right: 4),
                                    child: Icon(
                                      Icons.check,
                                      size: 12,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                Text(
                                  _matieres[index],
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: active
                                        ? AppColors.primary
                                        : AppColors.gray600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),

            /// CONTENT
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                children: [
                  /// ANNONCE 1
                  _AnnonceCard(
                    accentColor: AppColors.primary,
                    time: 'Il y a 10 min',
                    title: "Reprise des cours d'Économétrie",
                    body:
                        "La séance de rattrapage initialement prévue pour demain à 8h est confirmée dans l'amphi Idriss Déby. Pensez à apporter vos supports de cours.",
                    confirmCount: 42,
                    confirmerNames: const ['JD', 'MK'],
                    onTap: () {
                      context.push(AppRoutes.annonceDetail);
                    },
                    onConfirm: () {},
                  ),

                  const SizedBox(height: 14),

                  /// ANNONCE 2
                  _AnnonceCard(
                    accentColor: AppColors.red,
                    time: 'Il y a 2h',
                    title: 'Avis de Grève - Transport',
                    body:
                        "Attention, le service de bus universitaire sera perturbé ce jeudi 24 octobre en raison d'un mouvement d'humeur. Prévoyez des covoiturages via UniRide.",
                    confirmCount: 128,
                    confirmerNames: const [],
                    onTap: () {
                      context.push(AppRoutes.annonceDetail);
                    },
                    onConfirm: () {},
                  ),

                  const SizedBox(height: 14),

                  /// EVENEMENT
                  const _EvenementCard(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnnonceCard extends StatelessWidget {
  final Color accentColor;
  final String time;
  final String title;
  final String body;
  final int confirmCount;
  final List<String> confirmerNames;
  final VoidCallback onTap;
  final VoidCallback onConfirm;

  const _AnnonceCard({
    required this.accentColor,
    required this.time,
    required this.title,
    required this.body,
    required this.confirmCount,
    required this.confirmerNames,
    required this.onTap,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 4,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(18),
                  bottomLeft: Radius.circular(18),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// TOP
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF7ED),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.shield_outlined,
                                size: 12,
                                color: AppColors.orange,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Délégué vérifié',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.orange,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        Text(
                          time,
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.gray400,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    /// TITLE
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.gray800,
                      ),
                    ),

                    const SizedBox(height: 8),

                    /// BODY
                    Text(
                      body,
                      style: const TextStyle(
                        fontSize: 12.5,
                        height: 1.45,
                        color: AppColors.gray600,
                      ),
                    ),

                    const SizedBox(height: 16),

                    /// FOOTER
                    Row(
                      children: [
                        if (confirmerNames.isNotEmpty) ...[
                          ...confirmerNames.take(2).map(
                                (name) => Container(
                                  width: 20,
                                  height: 20,
                                  margin: const EdgeInsets.only(right: -5),
                                  decoration: BoxDecoration(
                                    color: AppColors.greenLight,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      name,
                                      style: const TextStyle(
                                        fontSize: 8,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.green,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                          const SizedBox(width: 10),
                        ],
                        Text(
                          '$confirmCount étudiants ont confirmé',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: accentColor,
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: onConfirm,
                          child: Row(
                            children: [
                              Icon(
                                Icons.check_circle_outline,
                                size: 16,
                                color: accentColor,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Confirmer',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: accentColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EvenementCard extends StatelessWidget {
  const _EvenementCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          /// IMAGE
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(18),
            ),
            child: Stack(
              children: [
                Image.network(
                  'https://images.unsplash.com/photo-1521587760476-6c12a4b040da',
                  height: 145,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.green,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 12,
                          color: Colors.white,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Évènement',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// CONTENT
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Conférence IA & Éducation',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.gray800,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Rejoignez-nous à la Bibliothèque Centrale pour une table ronde sur le futur de l'intelligence artificielle dans nos cursus.",
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.45,
                    color: AppColors.gray600,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    const Text(
                      '56 intéressés',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.green,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: const Row(
                        children: [
                          Text(
                            "S'inscrire",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(width: 5),
                          Icon(
                            Icons.add,
                            size: 14,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
