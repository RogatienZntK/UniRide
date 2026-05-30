import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_routes.dart';

class SetupStep2Page extends StatefulWidget {
  const SetupStep2Page({super.key});

  @override
  State<SetupStep2Page> createState() => _SetupStep2PageState();
}

class _SetupStep2PageState extends State<SetupStep2Page> {
  bool _hasMoto = true;
  String? _selectedFaculte;
  String? _selectedNiveau = 'Licence 1 (L1)';

  final List<String> _facultes = ['FASEG', 'FLASH', 'EPAC', 'FSA', 'FADESP', 'INJEPS'];
  final List<String> _niveaux = ['Licence 1 (L1)', 'Licence 2 (L2)', 'Licence 3 (L3)', 'Master 1', 'Master 2'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray50,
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
                    onTap: () => context.go(AppRoutes.setupStep1),
                    child: const Icon(Icons.arrow_back, size: 18, color: AppColors.primary),
                  ),
                  const Text('UniRide', style: TextStyle(color: AppColors.primary, fontSize: 16, fontWeight: FontWeight.w700)),
                  const Text('UAC ▼', style: TextStyle(fontSize: 12, color: AppColors.gray400)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Finalisez votre profil', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.gray800)),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Étape 2 sur 2', style: TextStyle(fontSize: 12, color: AppColors.gray400)),
                      const Text('100%', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.primary)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: const LinearProgressIndicator(
                      value: 1.0,
                      backgroundColor: AppColors.gray200,
                      valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                      minHeight: 4,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.gray200, width: 0.5),
                  ),
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('INFORMATIONS ACADÉMIQUES',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 0.5)),
                      const SizedBox(height: 14),

                      _buildLabel('Université'),
                      _buildDropdown('Université d\'Abomey-Calavi (UAC)', null, []),
                      const SizedBox(height: 12),

                      _buildLabel('Faculté / École'),
                      _buildDropdown('Sélectionnez votre faculté', _selectedFaculte, _facultes, (val) {
                        setState(() => _selectedFaculte = val);
                      }),
                      const SizedBox(height: 12),

                      _buildLabel('Niveau d\'étude'),
                      _buildDropdown(_selectedNiveau!, _selectedNiveau, _niveaux, (val) {
                        setState(() => _selectedNiveau = val);
                      }),
                      const SizedBox(height: 12),

                      _buildLabel('Département / Filière'),
                      const TextField(
                        decoration: InputDecoration(hintText: 'Ex: Génie Logiciel'),
                      ),
                      const SizedBox(height: 20),
                      const Divider(color: AppColors.gray200),
                      const SizedBox(height: 16),

                      const Text('PRÉFÉRENCES & LOCALISATION',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.primary, letterSpacing: 0.5)),
                      const SizedBox(height: 14),

                      _buildLabel('Quartier de résidence'),
                      TextField(
                        decoration: InputDecoration(
                          hintText: 'Où habitez-vous ?',
                          prefixIcon: const Icon(Icons.location_on_outlined, size: 18, color: AppColors.gray400),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: AppColors.gray200, width: 1.5),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: AppColors.gray200, width: 1.5),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Toggle moto
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.gray50,
                          border: Border.all(color: AppColors.gray200, width: 0.5),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Possédez-vous une moto ?', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.gray800)),
                                  SizedBox(height: 2),
                                  Text('Pour proposer des trajets', style: TextStyle(fontSize: 11, color: AppColors.gray400)),
                                ],
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.gray100,
                                borderRadius: BorderRadius.circular(50),
                                border: Border.all(color: AppColors.gray200),
                              ),
                              child: Row(
                                children: [
                                  GestureDetector(
                                    onTap: () => setState(() => _hasMoto = true),
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 150),
                                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: _hasMoto ? AppColors.green : Colors.transparent,
                                        borderRadius: BorderRadius.circular(50),
                                      ),
                                      child: Text('Oui',
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: _hasMoto ? Colors.white : AppColors.gray400,
                                          )),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () => setState(() => _hasMoto = false),
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 150),
                                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: !_hasMoto ? AppColors.gray400 : Colors.transparent,
                                        borderRadius: BorderRadius.circular(50),
                                      ),
                                      child: Text('Non',
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: !_hasMoto ? Colors.white : AppColors.gray400,
                                          )),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),

                      _buildLabel('Bio (Optionnel)'),
                      const TextField(
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: 'Parlez-nous un peu de vous...',
                          alignLabelWithHint: true,
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Photo add
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                              child: const Icon(Icons.account_circle_outlined, size: 22, color: Colors.white),
                            ),
                            const SizedBox(width: 12),
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Photo de profil', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.gray800)),
                                Text('Ajouter une photo maintenant', style: TextStyle(fontSize: 11, color: AppColors.primary, fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () => context.go(AppRoutes.home),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('Terminer mon inscription'),
                              SizedBox(width: 8),
                              Icon(Icons.check_circle_outline, size: 18),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Center(
                        child: RichText(
                          textAlign: TextAlign.center,
                          text: const TextSpan(
                            style: TextStyle(fontSize: 11, color: AppColors.gray400, fontFamily: 'Outfit'),
                            children: [
                              TextSpan(text: 'En terminant, vous acceptez nos '),
                              TextSpan(text: 'Conditions d\'Utilisation', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                              TextSpan(text: '.'),
                            ],
                          ),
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

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.gray600)),
    );
  }

  Widget _buildDropdown(String hint, String? value, List<String> items, [ValueChanged<String?>? onChanged]) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.gray200, width: 1.5),
        borderRadius: BorderRadius.circular(8),
        color: AppColors.white,
      ),
      child: DropdownButton<String>(
        isExpanded: true,
        underline: const SizedBox(),
        hint: Text(hint, style: const TextStyle(fontSize: 14, color: AppColors.gray400)),
        value: value,
        items: items.map((e) => DropdownMenuItem(value: e, child: Text(e, style: const TextStyle(fontSize: 14)))).toList(),
        onChanged: onChanged,
      ),
    );
  }
}
