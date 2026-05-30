import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_routes.dart';

class SetupStep1Page extends StatelessWidget {
  const SetupStep1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => context.go(AppRoutes.otp),
                    child: const Row(
                      children: [
                        Icon(Icons.arrow_back, size: 18, color: AppColors.primary),
                      ],
                    ),
                  ),
                  const Text('UniRide', style: TextStyle(color: AppColors.primary, fontSize: 16, fontWeight: FontWeight.w700)),
                  const Text('UAC ▼', style: TextStyle(fontSize: 12, color: AppColors.gray400)),
                ],
              ),
            ),
            // Progress
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('ÉTAPE 1 SUR 2', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.primary)),
                      const Text('50%', style: TextStyle(fontSize: 11, color: AppColors.gray400)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: const LinearProgressIndicator(
                      value: 0.5,
                      backgroundColor: AppColors.gray200,
                      valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                      minHeight: 4,
                    ),
                  ),
                ],
              ),
            ),
            // Contenu scrollable
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.gray200, width: 0.5),
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Configurez votre profil',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.gray800),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Parlez-nous de vous pour commencer à partager vos trajets avec d\'autres étudiants.',
                        style: TextStyle(fontSize: 13, color: AppColors.gray400, height: 1.5),
                      ),
                      const SizedBox(height: 20),

                      // Avatar
                      Center(
                        child: Stack(
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: const BoxDecoration(color: AppColors.gray100, shape: BoxShape.circle),
                              child: const Icon(Icons.person_outline, size: 36, color: AppColors.gray400),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                width: 26,
                                height: 26,
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white, width: 2),
                                ),
                                child: const Icon(Icons.camera_alt, size: 13, color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Center(
                        child: Text('Ajouter une photo', style: TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w600)),
                      ),
                      const SizedBox(height: 20),

                      // Prénom
                      const Text('Prénom', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.gray600)),
                      const SizedBox(height: 6),
                      const TextField(
                        decoration: InputDecoration(hintText: 'Ex: Koffi'),
                      ),
                      const SizedBox(height: 14),

                      // Nom
                      const Text('Nom', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.gray600)),
                      const SizedBox(height: 6),
                      const TextField(
                        decoration: InputDecoration(hintText: 'Ex: Mensah'),
                      ),
                      const SizedBox(height: 14),

                      // Téléphone
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Numéro de téléphone', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.gray600)),
                          const Icon(Icons.lock_outline, size: 14, color: AppColors.gray400),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Stack(
                        alignment: Alignment.centerRight,
                        children: [
                          TextFormField(
                            initialValue: '+229 90 00 00 00',
                            readOnly: true,
                            style: const TextStyle(color: AppColors.gray600),
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: AppColors.gray50,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: AppColors.gray200, width: 1.5),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: const BorderSide(color: AppColors.gray200, width: 1.5),
                              ),
                              contentPadding: const EdgeInsets.fromLTRB(14, 12, 80, 12),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(right: 12),
                            child: Text('VÉRIFIÉ', style: TextStyle(color: AppColors.green, fontSize: 11, fontWeight: FontWeight.w700)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => context.go(AppRoutes.setupStep2),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Suivant'),
                              SizedBox(width: 8),
                              Icon(Icons.arrow_forward, size: 18),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Center(
                        child: Text(
                          'Étape 1 de l\'enregistrement de votre profil étudiant',
                          style: TextStyle(fontSize: 11, color: AppColors.gray400),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
