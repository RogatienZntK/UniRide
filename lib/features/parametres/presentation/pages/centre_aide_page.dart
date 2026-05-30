import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../parametres/presentation/pages/centre_aide_page.dart';

class CentreAidePage extends StatefulWidget {
  const CentreAidePage({super.key});
  @override
  State<CentreAidePage> createState() => _CentreAidePageState();
}

class _CentreAidePageState extends State<CentreAidePage> {
  int? _expandedIndex;

  final List<Map<String, String>> _faqs = [
    {
      'q': 'Comment réserver un trajet ?',
      'a': 'Depuis l\'accueil, appuyez sur "Trajets", choisissez un conducteur disponible et appuyez sur "Réserver". Confirmez votre réservation et vous recevrez une notification de confirmation.',
    },
    {
      'q': 'Quels sont les modes de paiement ?',
      'a': 'Nous acceptons les paiements via Mobile Money (MTN & Moov), ainsi que les espèces directement au conducteur lors de l\'embarquement.',
    },
    {
      'q': 'Annuler une réservation',
      'a': 'Vous pouvez annuler une réservation jusqu\'à 30 minutes avant le départ sans frais. Rendez-vous dans "Mes trajets" > "Annuler".',
    },
    {
      'q': 'Sécurité et objets trouvés',
      'a': 'Tous nos conducteurs sont vérifiés. En cas d\'objet perdu, contactez le conducteur via WhatsApp ou signalez un problème dans l\'application.',
    },
    {
      'q': 'Comment devenir conducteur ?',
      'a': 'Complétez votre profil en activant l\'option "Je propose des trajets" et renseignez votre véhicule. Votre profil sera vérifié sous 24h.',
    },
  ];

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
                  const Text('UAC ▼',
                      style:
                          TextStyle(fontSize: 12, color: AppColors.gray400)),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const Text('Centre d\'aide',
                      style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: AppColors.gray800)),
                  const SizedBox(height: 4),
                  const Text('Comment pouvons-nous vous aider aujourd\'hui ?',
                      style:
                          TextStyle(fontSize: 13, color: AppColors.gray400)),
                  const SizedBox(height: 16),

                  // Recherche
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.gray200, width: 0.5),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.search,
                            size: 18, color: AppColors.gray400),
                        SizedBox(width: 10),
                        Text('Rechercher un article ou une question...',
                            style: TextStyle(
                                fontSize: 13, color: AppColors.gray400)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // FAQ label
                  const Text('QUESTIONS FRÉQUENTES',
                      style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.gray400,
                          letterSpacing: 0.5)),
                  const SizedBox(height: 10),

                  // FAQ items
                  ...List.generate(_faqs.length, (i) {
                    final expanded = _expandedIndex == i;
                    return GestureDetector(
                      onTap: () => setState(
                          () => _expandedIndex = expanded ? null : i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: expanded
                                ? AppColors.primary
                                : AppColors.gray200,
                            width: expanded ? 1.5 : 0.5,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      _faqs[i]['q']!,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: expanded
                                            ? AppColors.primary
                                            : AppColors.gray800,
                                      ),
                                    ),
                                  ),
                                  Icon(
                                    expanded
                                        ? Icons.keyboard_arrow_up
                                        : Icons.keyboard_arrow_down,
                                    color: expanded
                                        ? AppColors.primary
                                        : AppColors.gray400,
                                    size: 22,
                                  ),
                                ],
                              ),
                            ),
                            if (expanded)
                              Padding(
                                padding: const EdgeInsets.fromLTRB(
                                    16, 0, 16, 16),
                                child: Text(
                                  _faqs[i]['a']!,
                                  style: const TextStyle(
                                      fontSize: 13,
                                      color: AppColors.gray600,
                                      height: 1.5),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 16),

                  // Contact card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.gray50,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.gray200, width: 0.5),
                    ),
                    child: Column(
                      children: [
                        const Text('Tu n\'as pas trouvé ta réponse ?',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: AppColors.gray800),
                            textAlign: TextAlign.center),
                        const SizedBox(height: 6),
                        const Text(
                            'Notre équipe est disponible pour t\'aider personnellement.',
                            style: TextStyle(
                                fontSize: 13, color: AppColors.gray400),
                            textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text(
                                        'Problème signalé. Notre équipe vous contactera.'),
                                    backgroundColor: AppColors.primary,
                                    behavior: SnackBarBehavior.floating),
                              );
                            },
                            icon: const Icon(Icons.warning_amber_outlined,
                                size: 18),
                            label: const Text('Signaler un problème'),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
