import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_routes.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray50,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 60),
            const Text(
              'UniRide',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            const Spacer(),
            // Card flottante bas
            Container(
              decoration: const BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 24, offset: Offset(0, -4))],
              ),
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Quel est ton numéro ?',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.gray800),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'On t\'envoie un code SMS gratuit',
                    style: TextStyle(fontSize: 14, color: AppColors.gray400),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Numéro de téléphone',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.gray600),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.primary, width: 1.5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                          decoration: const BoxDecoration(
                            color: AppColors.gray50,
                            border: Border(right: BorderSide(color: AppColors.gray200, width: 1.5)),
                          ),
                          child: const Row(
                            children: [
                              Text('🇧🇯', style: TextStyle(fontSize: 18)),
                              SizedBox(width: 6),
                              Text('+229', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                            ],
                          ),
                        ),
                        Expanded(
                          child: TextField(
                            keyboardType: TextInputType.phone,
                            decoration: const InputDecoration(
                              hintText: '01 00 00 00 00',
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                              hintStyle: TextStyle(color: AppColors.gray400),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => context.go(AppRoutes.otp),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Envoyer le code'),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward, size: 18),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.lock_outline, size: 14, color: AppColors.gray400),
                      SizedBox(width: 6),
                      Text(
                        'Ton numéro ne sera jamais public',
                        style: TextStyle(fontSize: 12, color: AppColors.gray400),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Besoin d\'aide ? ', style: TextStyle(fontSize: 12, color: AppColors.gray400)),
                      GestureDetector(
                        onTap: () {},
                        child: const Text(
                          'Contacte le support',
                          style: TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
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
