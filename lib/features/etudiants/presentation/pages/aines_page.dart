import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../shared/layouts/main_layout.dart';

class AinesPage extends StatefulWidget {
  const AinesPage({super.key});

  @override
  State<AinesPage> createState() => _AinesPageState();
}

class _AinesPageState extends State<AinesPage> {
  int _filterIndex = 0;
  final _filters = ['Toutes les facultés', 'Filière', 'Niveau (L3+)'];

  final List<Map<String, dynamic>> _aines = [
    {'initiale': 'K', 'name': 'Koffi Mensah', 'fac': 'FSA · Agronomie · Master 1', 'lieu': 'Calavi Kpota', 'color': AppColors.primaryLight, 'textColor': AppColors.primary},
    {'initiale': 'S', 'name': 'Sènami Akodé', 'fac': 'EPAC · Génie Civil · Master 2', 'lieu': 'Abomey-Calavi', 'color': AppColors.orangeLight, 'textColor': AppColors.orange},
    {'initiale': 'A', 'name': 'Ablawa Hounkpatin', 'fac': 'FADESP · Droit · L3', 'lieu': 'Zogbadjè', 'color': const Color(0xFFFCE7F3), 'textColor': Color(0xFFBE185D)},
    {'initiale': 'M', 'name': 'Mawuena Dossou', 'fac': 'FLASH · Sociologie · Master 1', 'lieu': 'Godomey', 'color': AppColors.greenLight, 'textColor': AppColors.green},
  ];

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 4,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              color: AppColors.white,
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.menu, size: 22, color: AppColors.gray600),
                          const SizedBox(width: 8),
                          const Text('UniRide', style: TextStyle(color: AppColors.primary, fontSize: 18, fontWeight: FontWeight.w700)),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(50)),
                        child: const Text('UAC ▾', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text('Trouver un aîné', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.gray800)),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(50)),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.location_on, size: 14, color: Colors.white),
                        SizedBox(width: 6),
                        Text('Université d\'Abomey-Calavi (UAC)', style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                        SizedBox(width: 6),
                        Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.white),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(_filters.length, (i) {
                        final active = i == _filterIndex;
                        return GestureDetector(
                          onTap: () => setState(() => _filterIndex = i),
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                            decoration: BoxDecoration(
                              color: active ? AppColors.primaryLight : AppColors.white,
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(color: active ? AppColors.primary : AppColors.gray200, width: active ? 1.5 : 1),
                            ),
                            child: Text(_filters[i],
                                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: active ? AppColors.primary : AppColors.gray800)),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: _aines.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) {
                  final a = _aines[i];
                  return Container(
                    padding: const EdgeInsets.all(14),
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
                            Container(
                              width: 70, height: 70,
                              decoration: BoxDecoration(
                                color: a['color'] as Color,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Text(
                                  a['initiale'] as String,
                                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: a['textColor'] as Color),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(a['name'] as String, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.gray800)),
                                  const SizedBox(height: 2),
                                  Text(a['fac'] as String, style: const TextStyle(fontSize: 12, color: AppColors.gray600)),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      const Icon(Icons.location_on_outlined, size: 12, color: AppColors.gray400),
                                      const SizedBox(width: 3),
                                      Text(a['lieu'] as String, style: const TextStyle(fontSize: 12, color: AppColors.gray400)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                              decoration: BoxDecoration(
                                color: AppColors.green,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: 6, height: 6,
                                        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                                      ),
                                      const SizedBox(width: 4),
                                      const Text('AÎNÉ', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700)),
                                    ],
                                  ),
                                  const Text('DISPONIBLE', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700)),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.message_outlined, size: 16),
                            label: const Text('Contacter sur WhatsApp'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              elevation: 0,
                              textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, fontFamily: 'Outfit'),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
