import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';

class DemanderTrajetPage extends StatefulWidget {
  const DemanderTrajetPage({super.key});
  @override
  State<DemanderTrajetPage> createState() => _DemanderTrajetPageState();
}

class _DemanderTrajetPageState extends State<DemanderTrajetPage> {
  final Set<String> _selectedDays = {'Lun', 'Mer', 'Ven'};
  final _days = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray50,
      body: SafeArea(
        child: Column(
          children: [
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
                    child: Text('Demander un trajet',
                        style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.primary)),
                  ),
                  const Text('UAC ▼', style: TextStyle(fontSize: 13, color: AppColors.gray400)),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Formulaire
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
                          // Point de départ
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                children: [
                                  Container(
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(color: AppColors.primary, width: 3),
                                      color: AppColors.white,
                                    ),
                                  ),
                                  Container(width: 2, height: 40, color: AppColors.gray200),
                                  Container(
                                    width: 18,
                                    height: 18,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppColors.primary.withOpacity(0.2),
                                    ),
                                    child: const Icon(Icons.location_on, size: 11, color: AppColors.primary),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('Point de départ', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.gray600)),
                                    const SizedBox(height: 6),
                                    TextField(
                                      decoration: InputDecoration(
                                        hintText: 'Entrez votre quartier',
                                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.gray200, width: 1.5)),
                                        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.gray200, width: 1.5)),
                                        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: AppColors.primary, width: 1.5)),
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    const Text('Destination', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.gray600)),
                                    const SizedBox(height: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                                      decoration: BoxDecoration(
                                        color: AppColors.gray50,
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(color: AppColors.gray200, width: 1.5),
                                      ),
                                      child: const Row(
                                        children: [
                                          Text('UAC', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: AppColors.gray800)),
                                          SizedBox(width: 6),
                                          Text('(Abomey-Calavi)', style: TextStyle(fontSize: 14, color: AppColors.gray600)),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Heure préférée
                          const Text('Heure préférée', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.gray600)),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: AppColors.gray200, width: 1.5),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.access_time_outlined, size: 16, color: AppColors.gray400),
                                      SizedBox(width: 8),
                                      Text('--:-- --', style: TextStyle(fontSize: 14, color: AppColors.gray400)),
                                      Spacer(),
                                      Icon(Icons.access_time, size: 16, color: AppColors.gray400),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
                                decoration: BoxDecoration(
                                  border: Border.all(color: AppColors.gray200, width: 1.5),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(Icons.info_outline, size: 14, color: AppColors.gray400),
                                    SizedBox(width: 4),
                                    Text('+/- 15 min', style: TextStyle(fontSize: 12, color: AppColors.gray600)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Fréquence
                          const Text('Fréquence (Jours)', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.gray600)),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: _days.map((day) {
                              final selected = _selectedDays.contains(day);
                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    if (selected) _selectedDays.remove(day);
                                    else _selectedDays.add(day);
                                  });
                                },
                                child: Container(
                                  width: 60,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    color: selected ? AppColors.primary : AppColors.white,
                                    borderRadius: BorderRadius.circular(50),
                                    border: Border.all(color: selected ? AppColors.primary : AppColors.gray200, width: 1.5),
                                  ),
                                  child: Center(
                                    child: Text(day, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: selected ? Colors.white : AppColors.gray600)),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 20),

                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Demande publiée !'), backgroundColor: AppColors.green, behavior: SnackBarBehavior.floating),
                                );
                                context.pop();
                              },
                              icon: const Icon(Icons.send_outlined, size: 18),
                              label: const Text('Publier ma demande'),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Demandes similaires
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Demandes similaires', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.gray800)),
                        Text('Voir tout', style: TextStyle(fontSize: 13, color: AppColors.primary, fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const SizedBox(height: 12),

                    _SimilarRequest(name: 'Amina K.', initiale: 'A', route: 'Akpakpa → UAC', heure: '7:15', days: ['L', 'M', 'V']),
                    const SizedBox(height: 10),
                    _SimilarRequest(name: 'Jean-Luc D.', initiale: 'J', route: 'Fidjrossè → UAC', heure: '6:45', days: ['L', 'M', 'M', 'J']),
                    const SizedBox(height: 12),

                    // Covoiturage intelligent
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.people_alt_outlined, color: AppColors.primary, size: 28),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Covoiturage Intelligent', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.primary)),
                                SizedBox(height: 4),
                                Text("Nous vous alerterons dès qu'un chauffeur propose ce trajet.", style: TextStyle(fontSize: 12, color: AppColors.gray600, height: 1.4)),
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
}

class _SimilarRequest extends StatelessWidget {
  final String name, initiale, route, heure;
  final List<String> days;
  const _SimilarRequest({required this.name, required this.initiale, required this.route, required this.heure, required this.days});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gray200, width: 0.5),
      ),
      child: Row(
        children: [
          Container(
            width: 44, height: 44,
            decoration: const BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle),
            child: Center(child: Text(initiale, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.primary))),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.gray800)),
                const SizedBox(height: 2),
                Text(route, style: const TextStyle(fontSize: 12, color: AppColors.gray400)),
                const SizedBox(height: 6),
                Row(
                  children: days.map((d) => Container(
                    width: 24, height: 24,
                    margin: const EdgeInsets.only(right: 4),
                    decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                    child: Center(child: Text(d, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700))),
                  )).toList(),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(color: AppColors.greenLight, borderRadius: BorderRadius.circular(6)),
            child: Text(heure, style: const TextStyle(color: AppColors.green, fontWeight: FontWeight.w700, fontSize: 13)),
          ),
        ],
      ),
    );
  }
}
