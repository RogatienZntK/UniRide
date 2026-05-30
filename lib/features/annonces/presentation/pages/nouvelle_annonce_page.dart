import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';

class NouvelleAnnoncePage extends StatefulWidget {
  const NouvelleAnnoncePage({super.key});
  @override
  State<NouvelleAnnoncePage> createState() => _NouvelleAnnoncePageState();
}

class _NouvelleAnnoncePageState extends State<NouvelleAnnoncePage> {
  int _categorieIndex = 0;
  bool _audienceCible = true;
  final _categories = ['Cours annulé', 'Examen', 'Résultats', 'Bourse', 'Évènement'];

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
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: const Icon(Icons.close, size: 22, color: AppColors.gray600),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text('Nouvelle annonce — FASEG',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.primary)),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.gray100,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: AppColors.gray200),
                    ),
                    child: const Text('Brouillon',
                        style: TextStyle(fontSize: 12, color: AppColors.gray600, fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Catégorie de l\'annonce',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.gray800)),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: List.generate(_categories.length, (i) {
                        final active = i == _categorieIndex;
                        return GestureDetector(
                          onTap: () => setState(() => _categorieIndex = i),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                              color: active ? AppColors.primary : AppColors.white,
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(color: active ? AppColors.primary : AppColors.gray200, width: active ? 0 : 1.5),
                            ),
                            child: Text(_categories[i],
                                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: active ? Colors.white : AppColors.gray600)),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 16),

                    // Formulaire
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.gray200, width: 0.5),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Titre de l\'annonce',
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.gray600)),
                          const SizedBox(height: 8),
                          TextField(
                            decoration: InputDecoration(
                              hintText: 'Ex: Report du cours de Macroéconomie',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.gray200, width: 1.5)),
                              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.gray200, width: 1.5)),
                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.primary, width: 1.5)),
                            ),
                          ),
                          const SizedBox(height: 14),
                          const Text('Message',
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.gray600)),
                          const SizedBox(height: 8),
                          TextField(
                            maxLines: 6,
                            decoration: InputDecoration(
                              hintText: 'Détaillez les informations importantes ici...',
                              alignLabelWithHint: true,
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.gray200, width: 1.5)),
                              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.gray200, width: 1.5)),
                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.primary, width: 1.5)),
                            ),
                          ),
                          const SizedBox(height: 14),

                          // Pièce jointe
                          GestureDetector(
                            onTap: () {},
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: AppColors.gray200, width: 1.5, style: BorderStyle.solid),
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.attach_file, color: AppColors.gray400, size: 18),
                                  SizedBox(width: 8),
                                  Text('Ajouter une pièce jointe (PDF, Image)',
                                      style: TextStyle(fontSize: 13, color: AppColors.gray400)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Audience cible
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.gray200, width: 0.5),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Audience cible',
                                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.gray800)),
                                SizedBox(height: 3),
                                Text('Qui doit voir cette annonce ?',
                                    style: TextStyle(fontSize: 12, color: AppColors.gray400)),
                              ],
                            ),
                          ),
                          Switch(
                            value: _audienceCible,
                            onChanged: (v) => setState(() => _audienceCible = v),
                            activeColor: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Annonce publiée avec succès !'), backgroundColor: AppColors.green, behavior: SnackBarBehavior.floating),
                          );
                          context.pop();
                        },
                        icon: const Icon(Icons.send_outlined, size: 18),
                        label: const Text("Publier l'annonce"),
                      ),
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
