import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../shared/layouts/main_layout.dart';

class TrajetsPage extends StatefulWidget {
  const TrajetsPage({super.key});
  @override
  State<TrajetsPage> createState() => _TrajetsPageState();
}

class _TrajetsPageState extends State<TrajetsPage> {
  int _filterIndex = 0;
  final _filters = ['Quartier', 'Heure', 'Places', 'Type'];
  final _filterIcons = [Icons.home_outlined, Icons.access_time_outlined, Icons.people_outline, Icons.two_wheeler_outlined];

  final List<Map<String, dynamic>> _trajets = [
    {'name': 'Koffi A.', 'initiale': 'K', 'price': '500 FCFA', 'places': '2 places dispos', 'depart': 'Calavi (Zogbadjè)', 'departHeure': '07:30', 'dest': 'UAC (Entrée Principale)', 'destHeure': '07:50', 'bgHex': 0xFFEFF6FF, 'fgHex': 0xFF2563EB},
    {'name': 'Marie-Claire S.', 'initiale': 'M', 'price': '300 FCFA', 'places': '1 place (Moto)', 'depart': 'Godomey (Échangeur)', 'departHeure': '08:15', 'dest': 'UAC (Arrêt Bus)', 'destHeure': '08:40', 'bgHex': 0xFFFCE7F3, 'fgHex': 0xFFBE185D},
    {'name': 'Jean-Luc T.', 'initiale': 'J', 'price': '800 FCFA', 'places': '3 places (Voiture)', 'depart': 'Cotonou (Cadjehoun)', 'departHeure': '06:45', 'dest': 'UAC (Entrée Nord)', 'destHeure': '07:30', 'bgHex': 0xFFFEF3C7, 'fgHex': 0xFFF59E0B},
  ];

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 2,
      child: Scaffold(
        backgroundColor: AppColors.gray50,
        floatingActionButton: FloatingActionButton(
          onPressed: () => context.push(AppRoutes.publierTrajet),
          backgroundColor: AppColors.orange,
          child: const Icon(Icons.add, color: Colors.white, size: 28),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Container(
                color: AppColors.white,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.menu, size: 22, color: AppColors.gray600),
                        const SizedBox(width: 10),
                        const Text('UniRide', style: TextStyle(color: AppColors.primary, fontSize: 18, fontWeight: FontWeight.w700)),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                          decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(50)),
                          child: const Row(children: [
                            Icon(Icons.location_on, size: 14, color: Colors.white),
                            SizedBox(width: 4),
                            Text('UAC ▾', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
                          ]),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Text('Trajets disponibles', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.gray800)),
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
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                              decoration: BoxDecoration(
                                color: active ? AppColors.primary : AppColors.white,
                                borderRadius: BorderRadius.circular(50),
                                border: Border.all(color: active ? AppColors.primary : AppColors.gray200),
                              ),
                              child: Row(children: [
                                Icon(_filterIcons[i], size: 14, color: active ? Colors.white : AppColors.gray600),
                                const SizedBox(width: 5),
                                Text(_filters[i], style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: active ? Colors.white : AppColors.gray600)),
                              ]),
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
                  itemCount: _trajets.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 14),
                  itemBuilder: (_, i) {
                    final t = _trajets[i];
                    return _TrajetCard(data: t, onReserver: () => _showSheet(context, t), onChat: () {});
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSheet(BuildContext context, Map<String, dynamic> trajet) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom + 20),
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.gray200, borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 16),
              Text('Réserver avec ${trajet['name']}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.gray800)),
              const SizedBox(height: 6),
              Text('${trajet['depart']} → ${trajet['dest']}', style: const TextStyle(fontSize: 13, color: AppColors.gray400)),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: AppColors.gray50, borderRadius: BorderRadius.circular(12)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Prix', style: TextStyle(fontSize: 14, color: AppColors.gray600)),
                    Text(trajet['price'] as String, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.primary)),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text('Réservation confirmée !'), backgroundColor: AppColors.green, behavior: SnackBarBehavior.floating)); },
                  child: const Text('Confirmer la réservation'),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(foregroundColor: AppColors.gray600, side: const BorderSide(color: AppColors.gray200), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)), padding: const EdgeInsets.symmetric(vertical: 14)),
                  child: const Text('Annuler'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TrajetCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final VoidCallback onReserver;
  final VoidCallback onChat;
  const _TrajetCard({required this.data, required this.onReserver, required this.onChat});

  @override
  Widget build(BuildContext context) {
    final bg = Color(data['bgHex'] as int);
    final fg = Color(data['fgHex'] as int);
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.gray200, width: 0.5),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            child: Row(
              children: [
                Container(width: 44, height: 44, decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
                    child: Center(child: Text(data['initiale'] as String, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: fg)))),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(data['name'] as String, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.gray800)),
                    const SizedBox(height: 3),
                    const Row(children: [
                      Icon(Icons.verified, size: 13, color: AppColors.green),
                      SizedBox(width: 4),
                      Text('CONDUCTEUR VÉRIFIÉ', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.green)),
                    ]),
                  ]),
                ),
                Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text(data['price'] as String, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.primary)),
                  const SizedBox(height: 2),
                  Text(data['places'] as String, style: const TextStyle(fontSize: 11, color: AppColors.gray400)),
                ]),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppColors.gray50, borderRadius: BorderRadius.circular(10)),
            child: Column(children: [
              Row(children: [
                Container(width: 10, height: 10, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.primary, width: 2.5), color: AppColors.white)),
                const SizedBox(width: 10),
                Expanded(child: Text(data['depart'] as String, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.gray800))),
                Text(data['departHeure'] as String, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.gray800)),
              ]),
              Padding(padding: const EdgeInsets.only(left: 4.5), child: Row(children: [Container(width: 1, height: 16, color: AppColors.gray200)])),
              Row(children: [
                Container(width: 10, height: 10, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.red, width: 2.5), color: AppColors.white)),
                const SizedBox(width: 10),
                Expanded(child: Text(data['dest'] as String, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.gray800))),
                Text(data['destHeure'] as String, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.gray400)),
              ]),
            ]),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            child: Row(children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: onReserver,
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)), padding: const EdgeInsets.symmetric(vertical: 13), textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, fontFamily: 'Outfit')),
                  child: const Text('Réserver'),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: onChat,
                child: Container(width: 46, height: 46, decoration: BoxDecoration(color: AppColors.green, borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.chat_bubble_outline, color: Colors.white, size: 20)),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}
