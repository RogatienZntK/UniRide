import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';

class AnnonceDetailPage extends StatelessWidget {
  const AnnonceDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: const Icon(Icons.arrow_back, size: 22, color: AppColors.primary),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text('FLASH INFO : FASEG',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.primary)),
                  ),
                  const Text('UAC ▼', style: TextStyle(fontSize: 12, color: AppColors.gray400)),
                ],
              ),
            ),
            const Divider(height: 0.5, color: AppColors.gray200),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Auteur
                    Row(
                      children: [
                        Container(
                          width: 40, height: 40,
                          decoration: const BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle),
                          child: const Center(child: Text('K', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 18))),
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text('Koffi Mensah', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.gray800)),
                                  SizedBox(width: 8),
                                  _VerifiedBadge(),
                                ],
                              ),
                              Text('Publié il y a 15 min', style: TextStyle(fontSize: 11, color: AppColors.gray400)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Article
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.gray200, width: 0.5),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Perturbation de la ligne Cotonou - Abomey-Calavi ce 14 Mars',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.gray800, height: 1.3),
                          ),
                          SizedBox(height: 16),
                          Text(
                            "Chers étudiants de la FASEG et usagers de la ligne principale, nous vous informons d'un ralentissement majeur au niveau du carrefour IITA en raison de travaux de voirie imprévus.",
                            style: TextStyle(fontSize: 14, color: AppColors.gray600, height: 1.6),
                          ),
                          SizedBox(height: 12),
                          Text(
                            "Les bus UniRide prévus pour 16h00 risquent d'avoir un retard de 20 à 30 minutes. Nous conseillons à ceux qui ont des examens en soirée de prendre des dispositions anticipées ou de privilégier le covoiturage via l'application.",
                            style: TextStyle(fontSize: 14, color: AppColors.gray600, height: 1.6),
                          ),
                          SizedBox(height: 12),
                          Text(
                            "Nous restons en contact avec le service technique pour vous tenir informés de l'évolution de la situation. Merci de votre patience.",
                            style: TextStyle(fontSize: 14, color: AppColors.gray600, height: 1.6),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Confirmations
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.greenLight,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          ...['J', 'A'].map((l) => Container(
                            width: 28, height: 28,
                            margin: const EdgeInsets.only(right: -6),
                            decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
                            child: Center(child: Text(l, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700))),
                          )),
                          Container(
                            width: 28, height: 28,
                            margin: const EdgeInsets.only(right: 10),
                            decoration: BoxDecoration(color: AppColors.green, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
                            child: const Center(child: Text('+42', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.w700))),
                          ),
                          const Expanded(
                            child: Text('45 étudiants ont confirmé',
                                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.green)),
                          ),
                          const Icon(Icons.check_circle, color: AppColors.green, size: 20),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Bouton confirmer
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Info confirmée !'), backgroundColor: AppColors.green, behavior: SnackBarBehavior.floating),
                          );
                        },
                        icon: const Icon(Icons.thumb_up_outlined, size: 18),
                        label: const Text('Confirmer cette info'),
                      ),
                    ),
                    const SizedBox(height: 12),

                    Center(
                      child: GestureDetector(
                        onTap: () {},
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.info_outline, size: 14, color: AppColors.gray400),
                            SizedBox(width: 4),
                            Text('Signaler un problème avec cette info',
                                style: TextStyle(fontSize: 12, color: AppColors.gray400, decoration: TextDecoration.underline)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Divider(color: AppColors.gray200),

                    // Commentaires header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Commentaires (12)',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.gray800)),
                        GestureDetector(
                          onTap: () {},
                          child: const Row(children: [
                            Text('Trier par', style: TextStyle(fontSize: 13, color: AppColors.primary)),
                            Icon(Icons.keyboard_arrow_down, size: 16, color: AppColors.primary),
                          ]),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Commentaires
                    _Comment(initiale: 'S', name: 'Sènami A.', time: '10 min', text: "Merci pour l'info ! Je vais prendre le covoiturage."),
                    const SizedBox(height: 10),
                    _Comment(initiale: 'A', name: 'Ablawa H.', time: '8 min', text: "J'ai contacté le chauffeur, il est déjà au courant."),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      // FAB partage
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.orange,
        mini: false,
        child: const Icon(Icons.share_outlined, color: Colors.white),
      ),
    );
  }
}

class _VerifiedBadge extends StatelessWidget {
  const _VerifiedBadge();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: AppColors.greenLight, borderRadius: BorderRadius.circular(50)),
      child: const Text('Délégué vérifié', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.green)),
    );
  }
}

class _Comment extends StatelessWidget {
  final String initiale, name, time, text;
  const _Comment({required this.initiale, required this.name, required this.time, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 34, height: 34,
          decoration: const BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle),
          child: Center(child: Text(initiale, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary))),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppColors.gray50, borderRadius: BorderRadius.circular(10)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Text(name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.gray800)),
                  const SizedBox(width: 6),
                  Text('· il y a $time', style: const TextStyle(fontSize: 11, color: AppColors.gray400)),
                ]),
                const SizedBox(height: 4),
                Text(text, style: const TextStyle(fontSize: 13, color: AppColors.gray600, height: 1.4)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
