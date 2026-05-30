import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';

class PublierTrajetPage extends StatefulWidget {
  const PublierTrajetPage({super.key});
  @override
  State<PublierTrajetPage> createState() => _PublierTrajetPageState();
}

class _PublierTrajetPageState extends State<PublierTrajetPage> {
  int _vehicleIndex = 0;
  int _places = 3;
  final _vehicles = [
    {'label': 'Voiture', 'icon': Icons.directions_car_outlined},
    {'label': 'Moto', 'icon': Icons.two_wheeler_outlined},
    {'label': 'Autre', 'icon': Icons.commute_outlined},
  ];
  final _prixController = TextEditingController(text: '500');
  final _departController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray50,
      body: SafeArea(
        child: Column(
          children: [
            // AppBar custom
            Container(
              color: AppColors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: const Icon(Icons.arrow_back, size: 22, color: AppColors.primary),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text('Publier un trajet',
                        style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.primary)),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: const Text('Aide',
                        style: TextStyle(fontSize: 14, color: AppColors.primary, fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Formulaire principal
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.gray200, width: 0.5),
                      ),
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Départ
                          _buildLabel('Quartier de départ'),
                          TextField(
                            controller: _departController,
                            decoration: InputDecoration(
                              hintText: 'Ex: Calavi Kpota, Akpakpa...',
                              prefixIcon: const Icon(Icons.location_on_outlined,
                                  color: AppColors.primary, size: 20),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: const BorderSide(color: AppColors.gray200, width: 1.5)),
                              enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: const BorderSide(color: AppColors.gray200, width: 1.5)),
                              focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: const BorderSide(color: AppColors.primary, width: 1.5)),
                            ),
                          ),
                          // Separator arrow
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                    color: AppColors.gray100,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: AppColors.gray200)),
                                child: const Icon(Icons.keyboard_arrow_down,
                                    size: 18, color: AppColors.gray600),
                              ),
                            ),
                          ),
                          // Destination
                          _buildLabel('Destination'),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                            decoration: BoxDecoration(
                              color: AppColors.gray50,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: AppColors.gray200, width: 1.5),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 28,
                                  height: 28,
                                  decoration: const BoxDecoration(
                                      color: AppColors.green, shape: BoxShape.circle),
                                  child: const Icon(Icons.school_outlined,
                                      color: Colors.white, size: 16),
                                ),
                                const SizedBox(width: 10),
                                const Text('UAC',
                                    style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.gray800)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Date/Heure + Places
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildLabel('Date et Heure'),
                                    TextField(
                                      readOnly: true,
                                      onTap: () async {
                                        await showDatePicker(
                                          context: context,
                                          initialDate: DateTime.now(),
                                          firstDate: DateTime.now(),
                                          lastDate: DateTime.now().add(const Duration(days: 30)),
                                        );
                                      },
                                      decoration: InputDecoration(
                                        hintText: 'jj/mm/aaaa --:--',
                                        suffixIcon: const Icon(Icons.calendar_today_outlined,
                                            size: 16, color: AppColors.gray400),
                                        border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(10),
                                            borderSide: const BorderSide(color: AppColors.gray200, width: 1.5)),
                                        enabledBorder: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(10),
                                            borderSide: const BorderSide(color: AppColors.gray200, width: 1.5)),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _buildLabel('Places disponibles'),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                                    decoration: BoxDecoration(
                                      border: Border.all(color: AppColors.gray200, width: 1.5),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () { if (_places > 1) setState(() => _places--); },
                                          child: Container(
                                            width: 30, height: 30,
                                            decoration: BoxDecoration(color: AppColors.gray100, shape: BoxShape.circle),
                                            child: const Icon(Icons.remove, size: 16, color: AppColors.gray600),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Text('$_places',
                                            style: const TextStyle(
                                                fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.gray800)),
                                        const SizedBox(width: 12),
                                        GestureDetector(
                                          onTap: () { if (_places < 6) setState(() => _places++); },
                                          child: Container(
                                            width: 30, height: 30,
                                            decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                                            child: const Icon(Icons.add, size: 16, color: Colors.white),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // Prix
                          _buildLabel('Prix par passager (FCFA)'),
                          TextField(
                            controller: _prixController,
                            keyboardType: TextInputType.number,
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.gray800),
                            decoration: InputDecoration(
                              suffixText: 'FCFA',
                              suffixStyle: const TextStyle(color: AppColors.gray400, fontWeight: FontWeight.w600),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.gray200, width: 1.5)),
                              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.gray200, width: 1.5)),
                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.primary, width: 1.5)),
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text('Prix suggéré : 400 - 600 FCFA',
                              style: TextStyle(fontSize: 12, color: AppColors.gray400)),
                          const SizedBox(height: 16),

                          // Véhicule
                          _buildLabel('Type de véhicule'),
                          Wrap(
                            spacing: 10,
                            children: List.generate(_vehicles.length, (i) {
                              final v = _vehicles[i];
                              final active = i == _vehicleIndex;
                              return GestureDetector(
                                onTap: () => setState(() => _vehicleIndex = i),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: active ? AppColors.primary : AppColors.white,
                                    borderRadius: BorderRadius.circular(50),
                                    border: Border.all(color: active ? AppColors.primary : AppColors.gray200, width: 1.5),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(v['icon'] as IconData, size: 16, color: active ? Colors.white : AppColors.gray600),
                                      const SizedBox(width: 6),
                                      Text(v['label'] as String,
                                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: active ? Colors.white : AppColors.gray600)),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ),
                          const SizedBox(height: 20),

                          // Publier
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: const Text('Trajet publié avec succès !'),
                                    backgroundColor: AppColors.green,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                                context.pop();
                              },
                              icon: const Icon(Icons.send_outlined, size: 18),
                              label: const Text('Publier le trajet'),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Center(
                            child: Text(
                              'En publiant, vous acceptez la charte de sécurité UniRide.',
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 11, color: AppColors.gray400),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Conseil du jour
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.lightbulb_outline, color: AppColors.primary, size: 28),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Conseil du jour',
                                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.primary)),
                                SizedBox(height: 4),
                                Text('Soyez ponctuel pour fidéliser vos passagers et obtenir de meilleures notes.',
                                    style: TextStyle(fontSize: 12, color: AppColors.gray600, height: 1.4)),
                              ],
                            ),
                          ),
                        ],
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

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.gray600)),
    );
  }
}
