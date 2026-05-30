import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_routes.dart';
import '../../../../shared/layouts/main_layout.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});
  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 5,
      child: Scaffold(
        backgroundColor: AppColors.gray50,
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: Container(
                color: AppColors.white,
                padding: const EdgeInsets.fromLTRB(16,12,16,12),
                child: Row(children: [
                  const Icon(Icons.menu, size: 22, color: AppColors.gray600),
                  const SizedBox(width: 10),
                  const Expanded(child: Text('UniRide', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.primary))),
                  GestureDetector(onTap: () => context.push(AppRoutes.parametres), child: Container(padding: const EdgeInsets.all(8), decoration: const BoxDecoration(color: AppColors.gray100, shape: BoxShape.circle), child: const Icon(Icons.settings_outlined, size: 20, color: AppColors.gray600))),
                  const SizedBox(width: 8),
                  Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7), decoration: BoxDecoration(color: AppColors.gray100, borderRadius: BorderRadius.circular(50), border: Border.all(color: AppColors.gray200)), child: const Text('UAC ▾', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.gray600))),
                ]),
              )),
              SliverToBoxAdapter(child: Container(
                color: AppColors.white,
                padding: const EdgeInsets.fromLTRB(16,24,16,20),
                child: Column(children: [
                  Stack(alignment: Alignment.bottomRight, children: [
                    Container(width: 96, height: 96, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: AppColors.gray200, width: 2), color: AppColors.gray100), child: const ClipOval(child: Center(child: Icon(Icons.person, size: 52, color: AppColors.gray400)))),
                    Container(width: 24, height: 24, decoration: BoxDecoration(color: AppColors.green, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2))),
                  ]),
                  const SizedBox(height: 14),
                  const Text('Koffi Emmanuela', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.gray800)),
                  const SizedBox(height: 8),
                  Wrap(alignment: WrapAlignment.center, spacing: 8, children: [
                    _Badge(label: 'FSA - Master 1', bg: AppColors.primary, textColor: Colors.white),
                    _Badge(label: 'Abomey-Calavi', bg: AppColors.gray100, textColor: AppColors.gray600),
                    _Badge(label: '🛵 Motocycliste', bg: AppColors.orangeLight, textColor: AppColors.orange),
                  ]),
                  const SizedBox(height: 16),
                  SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => context.push(AppRoutes.setupStep1), child: const Text('Modifier le profil'))),
                  const SizedBox(height: 20),
                  Row(children: [
                    _StatBox(value: '24', label: 'Trajets'),
                    const SizedBox(width: 10),
                    _StatBox(value: '4.9', label: 'Note ★'),
                    const SizedBox(width: 10),
                    _StatBox(value: '12k', label: 'Économie'),
                  ]),
                ]),
              )),
              SliverToBoxAdapter(child: const SizedBox(height: 12)),
              SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(16,0,16,10), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Text('Mes annonces', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.gray800)),
                GestureDetector(onTap: () {}, child: const Text('Voir tout', style: TextStyle(fontSize: 13, color: AppColors.primary, fontWeight: FontWeight.w600))),
              ]))),
              SliverToBoxAdapter(child: _AnnonceItem(icon: Icons.directions_bus_outlined, iconBg: AppColors.primaryLight, iconColor: AppColors.primary, title: 'UAC → Cadjèhoun', subtitle: 'Demain, 07:30', statusLabel: 'Actif', statusBg: AppColors.green, price: '500 FCFA', passagers: 1, isActive: true)),
              SliverToBoxAdapter(child: const SizedBox(height: 10)),
              SliverToBoxAdapter(child: _AnnonceItem(icon: Icons.history, iconBg: AppColors.gray100, iconColor: AppColors.gray400, title: 'Étoile → UAC', subtitle: 'Hier, 17:15', statusLabel: 'Terminé', statusBg: AppColors.gray400, price: '300 FCFA', passagers: 0, isActive: false)),
              SliverToBoxAdapter(child: const SizedBox(height: 20)),
              SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(16,0,16,10), child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                const Text('Avis reçus', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.gray800)),
                const Text('4.9 ★', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.orange)),
              ]))),
              SliverToBoxAdapter(child: _ReviewItem(initiale: 'S', name: 'Sènami A.', stars: 5, text: 'Excellente conductrice, très ponctuelle !', time: 'Il y a 2j')),
              SliverToBoxAdapter(child: const SizedBox(height: 10)),
              SliverToBoxAdapter(child: _ReviewItem(initiale: 'K', name: 'Koffi M.', stars: 4, text: 'Trajet agréable, bonne communication.', time: 'Il y a 5j')),
              SliverToBoxAdapter(child: const SizedBox(height: 30)),
            ],
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String label; final Color bg, textColor;
  const _Badge({required this.label, required this.bg, required this.textColor});
  @override Widget build(BuildContext context) => Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(50)), child: Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: textColor)));
}

class _StatBox extends StatelessWidget {
  final String value, label;
  const _StatBox({required this.value, required this.label});
  @override Widget build(BuildContext context) => Expanded(child: Container(padding: const EdgeInsets.symmetric(vertical: 14), decoration: BoxDecoration(color: AppColors.gray50, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.gray200, width: 0.5)), child: Column(children: [Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.primary)), const SizedBox(height: 4), Text(label, style: const TextStyle(fontSize: 12, color: AppColors.gray400))])));
}

class _AnnonceItem extends StatelessWidget {
  final IconData icon; final Color iconBg, iconColor, statusBg; final String title, subtitle, statusLabel, price; final int passagers; final bool isActive;
  const _AnnonceItem({required this.icon, required this.iconBg, required this.iconColor, required this.title, required this.subtitle, required this.statusLabel, required this.statusBg, required this.price, required this.passagers, required this.isActive});
  @override Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.symmetric(horizontal: 16),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.gray200, width: 0.5)),
    child: Column(children: [
      Row(children: [
        Container(width: 40, height: 40, decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(10)), child: Icon(icon, size: 20, color: iconColor)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.gray800)),
          Text(subtitle, style: TextStyle(fontSize: 12, color: AppColors.gray400, fontStyle: isActive ? FontStyle.normal : FontStyle.italic)),
        ])),
        Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5), decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(6)), child: Text(statusLabel, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700))),
      ]),
      if (isActive) ...[
        const SizedBox(height: 10),
        Row(children: [
          if (passagers > 0) ...[Container(width: 28, height: 28, decoration: const BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle), child: const Center(child: Text('A', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.primary)))), const SizedBox(width: 4), Text('+$passagers', style: const TextStyle(fontSize: 12, color: AppColors.gray400, fontWeight: FontWeight.w600))],
          const Spacer(),
          Text(price, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.primary)),
        ]),
      ] else ...[const SizedBox(height: 6), Align(alignment: Alignment.centerRight, child: Text(price, style: const TextStyle(fontSize: 14, color: AppColors.gray400)))],
    ]),
  );
}

class _ReviewItem extends StatelessWidget {
  final String initiale, name, text, time; final int stars;
  const _ReviewItem({required this.initiale, required this.name, required this.stars, required this.text, required this.time});
  @override Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.symmetric(horizontal: 16),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.gray200, width: 0.5)),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(width: 36, height: 36, decoration: const BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle), child: Center(child: Text(initiale, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)))),
      const SizedBox(width: 10),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Text(name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.gray800)), const SizedBox(width: 6), Row(children: List.generate(stars, (_) => const Icon(Icons.star, size: 12, color: AppColors.orange))), const Spacer(), Text(time, style: const TextStyle(fontSize: 11, color: AppColors.gray400))]),
        const SizedBox(height: 4),
        Text(text, style: const TextStyle(fontSize: 12, color: AppColors.gray600, height: 1.4)),
      ])),
    ]),
  );
}
