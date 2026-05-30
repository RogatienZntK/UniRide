import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../shared/layouts/main_layout.dart';

class CartePage extends StatefulWidget {
  const CartePage({super.key});

  @override
  State<CartePage> createState() => _CartePageState();
}

class _CartePageState extends State<CartePage> {
  Map<String, dynamic>? _selectedStudent;

  final List<Map<String, dynamic>> _students = [
    {'name': 'Amina Soglo', 'fac': 'FLASH · Master 1', 'quartier': 'Fidjrossè', 'transport': 'Moto', 'init': 'A', 'x': 0.45, 'y': 0.28},
    {'name': 'Sènami A.', 'fac': 'EPAC · Master 2', 'quartier': 'Calavi', 'transport': 'Voiture', 'init': 'S', 'x': 0.72, 'y': 0.42},
    {'name': 'Jean-Paul K.', 'fac': 'FSA · L3', 'quartier': 'Zogbadjè', 'transport': 'Moto', 'init': 'J', 'x': 0.22, 'y': 0.60},
  ];

  @override
  void initState() {
    super.initState();
    _selectedStudent = _students[0];
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 1,
      child: SafeArea(
        child: Column(
          children: [
            // Top nav
            Container(
              color: AppColors.white,
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(50)),
                    child: const Row(
                      children: [
                        Icon(Icons.location_on, size: 14, color: Colors.white),
                        SizedBox(width: 4),
                        Text('UAC ▾', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                  Container(
                    width: 36, height: 36,
                    decoration: const BoxDecoration(color: AppColors.gray100, shape: BoxShape.circle),
                    child: const Icon(Icons.person_outline, size: 18, color: AppColors.gray600),
                  ),
                ],
              ),
            ),

            // Map
            Expanded(
              child: Stack(
                children: [
                  // Fond carte simulée
                  Container(
                    color: const Color(0xFFE8F0E4),
                    child: CustomPaint(
                      painter: _MapPainter(),
                      child: const SizedBox.expand(),
                    ),
                  ),

                  // Barre de recherche + filtres
                  Positioned(
                    top: 10,
                    left: 12,
                    right: 12,
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(50),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 12, offset: const Offset(0, 2))],
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.search, size: 18, color: AppColors.gray400),
                              SizedBox(width: 10),
                              Expanded(
                                child: Text('Rechercher un étudiant ou un trajet...', style: TextStyle(fontSize: 13, color: AppColors.gray400)),
                              ),
                              Icon(Icons.tune, size: 18, color: AppColors.gray400),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              _FilterChip(label: 'Faculté', active: true),
                              const SizedBox(width: 8),
                              _FilterChip(label: 'Niveau'),
                              const SizedBox(width: 8),
                              _FilterChip(label: '🛵 Moto'),
                              const SizedBox(width: 8),
                              _FilterChip(label: 'Quartier'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Pins étudiants
                  ..._students.map((s) {
                    return Positioned(
                      left: MediaQuery.of(context).size.width * (s['x'] as double) - 20,
                      top: (MediaQuery.of(context).size.height * 0.35) * (s['y'] as double) + 60,
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedStudent = s),
                        child: Container(
                          width: 40, height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: _selectedStudent == s ? AppColors.primary : Colors.white,
                              width: 2.5,
                            ),
                            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 8)],
                          ),
                          child: Center(
                            child: Text(
                              s['init'] as String,
                              style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary, fontSize: 16),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),

            // Bottom sheet étudiant
            if (_selectedStudent != null)
              Container(
                decoration: const BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                  boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 24, offset: Offset(0, -4))],
                ),
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.gray200, borderRadius: BorderRadius.circular(2))),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Stack(
                          children: [
                            Container(
                              width: 54, height: 54,
                              decoration: BoxDecoration(
                                color: AppColors.primaryLight,
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.primary, width: 2),
                              ),
                              child: Center(
                                child: Text(
                                  _selectedStudent!['init'] as String,
                                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.primary),
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 2, right: 2,
                              child: Container(
                                width: 10, height: 10,
                                decoration: BoxDecoration(
                                  color: AppColors.green,
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white, width: 1.5),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(_selectedStudent!['name'] as String,
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.gray800)),
                            Text(_selectedStudent!['fac'] as String,
                                style: const TextStyle(fontSize: 13, color: AppColors.primary, fontWeight: FontWeight.w500)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: AppColors.gray50, borderRadius: BorderRadius.circular(8)),
                            child: Row(
                              children: [
                                const Icon(Icons.apartment_outlined, size: 18, color: AppColors.primary),
                                const SizedBox(width: 8),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Quartier', style: TextStyle(fontSize: 10, color: AppColors.gray400)),
                                    Text(_selectedStudent!['quartier'] as String,
                                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.gray800)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: AppColors.gray50, borderRadius: BorderRadius.circular(8)),
                            child: Row(
                              children: [
                                const Icon(Icons.two_wheeler_outlined, size: 18, color: AppColors.primary),
                                const SizedBox(width: 8),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Transport', style: TextStyle(fontSize: 10, color: AppColors.gray400)),
                                    Text(_selectedStudent!['transport'] as String,
                                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.gray800)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.message_outlined, size: 18),
                        label: const Text('Contacter sur WhatsApp'),
                      ),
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

class _FilterChip extends StatelessWidget {
  final String label;
  final bool active;
  const _FilterChip({required this.label, this.active = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: active ? AppColors.primary : AppColors.white,
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: active ? AppColors.primary : AppColors.gray200),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 4, offset: const Offset(0, 1))],
      ),
      child: Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: active ? Colors.white : AppColors.gray600)),
    );
  }
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD1E0CB)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke;

    // Routes horizontales
    canvas.drawLine(Offset(0, size.height * 0.3), Offset(size.width, size.height * 0.28), paint);
    paint.strokeWidth = 14;
    canvas.drawLine(Offset(0, size.height * 0.55), Offset(size.width, size.height * 0.58), paint);
    paint.strokeWidth = 6;
    canvas.drawLine(Offset(0, size.height * 0.78), Offset(size.width, size.height * 0.8), paint);

    // Routes verticales
    paint.strokeWidth = 6;
    canvas.drawLine(Offset(size.width * 0.22, 0), Offset(size.width * 0.26, size.height), paint);
    paint.strokeWidth = 10;
    canvas.drawLine(Offset(size.width * 0.55, 0), Offset(size.width * 0.5, size.height), paint);
    paint.strokeWidth = 5;
    canvas.drawLine(Offset(size.width * 0.8, 0), Offset(size.width * 0.83, size.height), paint);

    // Blocs bâtiments
    final buildingPaint = Paint()..color = const Color(0xFFC8D9C2)..style = PaintingStyle.fill;
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.3, size.height * 0.35, 60, 38), const Radius.circular(4)), buildingPaint);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.56, size.height * 0.38, 50, 32), const Radius.circular(4)), buildingPaint);
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(size.width * 0.06, size.height * 0.62, 42, 28), const Radius.circular(4)), buildingPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
