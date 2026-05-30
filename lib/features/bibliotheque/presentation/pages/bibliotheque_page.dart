import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../shared/layouts/main_layout.dart';

class BibliotequePage extends StatefulWidget {
  const BibliotequePage({super.key});
  @override
  State<BibliotequePage> createState() => _BibliotequePageState();
}

class _BibliotequePageState extends State<BibliotequePage> {
  int _faculteIndex = 0;
  int _matiereIndex = 0;
  final _facultes = ['FSA', 'FLASH', 'FADESP', 'ENEAM', 'EPAC'];
  final _matieres = ['Génie Civil', 'Agronomie', 'Électronique', 'Informatique'];
  final List<Map<String, dynamic>> _ressources = [
    {'icon': Icons.description_outlined, 'iconBg': 0xFFEFF6FF, 'iconColor': 0xFF2563EB, 'title': 'Résistance des Matériaux', 'subtitle': 'Cours complet - Semestre 3', 'tags': ['#Structure', '#Calcul'], 'type': 'PDF', 'typeBg': 0xFF2563EB},
    {'icon': Icons.folder_zip_outlined, 'iconBg': 0xFFFEF3C7, 'iconColor': 0xFFF59E0B, 'title': 'Annales Examens 2022', 'subtitle': 'Tous les modules de base', 'tags': ['#Archives'], 'type': 'ZIP', 'typeBg': 0xFFF59E0B},
    {'icon': Icons.play_circle_outline, 'iconBg': 0xFFDCFCE7, 'iconColor': 0xFF16A34A, 'title': 'Hydraulique Générale', 'subtitle': 'Vidéos de cours - L3', 'tags': ['#Vidéo', '#Eau'], 'type': 'MP4', 'typeBg': 0xFF16A34A},
  ];

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      currentIndex: 4,
      child: Scaffold(
        backgroundColor: AppColors.gray50,
        floatingActionButton: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: AppColors.gray800, borderRadius: BorderRadius.circular(6)),
              child: const Text('Soumettre un lien', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
            ),
            FloatingActionButton(
              onPressed: () => _showSheet(context),
              backgroundColor: AppColors.primary,
              child: const Icon(Icons.add, color: Colors.white),
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              Container(
                color: AppColors.white,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [
                      const Icon(Icons.menu, size: 22, color: AppColors.gray600),
                      const SizedBox(width: 10),
                      const Expanded(child: Text('UniRide', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.primary))),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                        decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(50)),
                        child: const Row(children: [Icon(Icons.location_on, size: 14, color: Colors.white), SizedBox(width: 4), Text('UAC ▾', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600))]),
                      ),
                    ]),
                    const SizedBox(height: 14),
                    const Text('Bibliothèque', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.gray800)),
                    const SizedBox(height: 4),
                    const Text('Accédez aux ressources académiques de votre faculté.', style: TextStyle(fontSize: 13, color: AppColors.gray400)),
                    const SizedBox(height: 14),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(_facultes.length, (i) {
                          final active = i == _faculteIndex;
                          return GestureDetector(
                            onTap: () => setState(() { _faculteIndex = i; _matiereIndex = 0; }),
                            child: Container(
                              margin: const EdgeInsets.only(right: 20),
                              padding: const EdgeInsets.only(bottom: 10),
                              decoration: BoxDecoration(border: Border(bottom: BorderSide(color: active ? AppColors.primary : Colors.transparent, width: 2.5))),
                              child: Text(_facultes[i], style: TextStyle(fontSize: 14, fontWeight: active ? FontWeight.w700 : FontWeight.w500, color: active ? AppColors.primary : AppColors.gray400)),
                            ),
                          );
                        }),
                      ),
                    ),
                    Container(height: 0.5, color: AppColors.gray200),
                    const SizedBox(height: 10),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(_matieres.length, (i) {
                          final active = i == _matiereIndex;
                          return GestureDetector(
                            onTap: () => setState(() => _matiereIndex = i),
                            child: Container(
                              margin: const EdgeInsets.only(right: 8, bottom: 10),
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                              decoration: BoxDecoration(
                                color: active ? AppColors.primary : AppColors.white,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: active ? AppColors.primary : AppColors.gray200),
                              ),
                              child: Text(_matieres[i], style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: active ? Colors.white : AppColors.gray600)),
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
                  itemCount: _ressources.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (_, i) => _RessourceCard(data: _ressources[i], onOpen: () {}),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSheet(BuildContext context) {
    showModalBottomSheet(
      context: context, isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom + 20),
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.gray200, borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 16),
            const Text('Soumettre un lien de ressource', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.gray800)),
            const SizedBox(height: 16),
            const TextField(decoration: InputDecoration(labelText: 'Lien Google Drive', hintText: 'https://drive.google.com/...', prefixIcon: Icon(Icons.link))),
            const SizedBox(height: 12),
            const TextField(decoration: InputDecoration(labelText: 'Titre de la ressource')),
            const SizedBox(height: 12),
            const TextField(decoration: InputDecoration(labelText: 'Matière')),
            const SizedBox(height: 20),
            SizedBox(width: double.infinity, child: ElevatedButton(
              onPressed: () { Navigator.pop(context); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ressource soumise !'), backgroundColor: AppColors.green, behavior: SnackBarBehavior.floating)); },
              child: const Text('Soumettre'),
            )),
          ]),
        ),
      ),
    );
  }
}

class _RessourceCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final VoidCallback onOpen;
  const _RessourceCard({required this.data, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    final bg = Color(data['iconBg'] as int);
    final fg = Color(data['iconColor'] as int);
    final typeBg = Color(data['typeBg'] as int);
    final tags = data['tags'] as List<String>;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white, borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.gray200, width: 0.5),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(width: 48, height: 48, decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)), child: Icon(data['icon'] as IconData, size: 24, color: fg)),
          const Spacer(),
          Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: typeBg, borderRadius: BorderRadius.circular(6)),
              child: Text(data['type'] as String, style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700))),
        ]),
        const SizedBox(height: 12),
        Text(data['title'] as String, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.gray800)),
        const SizedBox(height: 4),
        Text(data['subtitle'] as String, style: const TextStyle(fontSize: 13, color: AppColors.gray400)),
        const SizedBox(height: 10),
        Wrap(spacing: 6, children: tags.map((t) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: AppColors.primaryLight, borderRadius: BorderRadius.circular(6)),
          child: Text(t, style: const TextStyle(fontSize: 11, color: AppColors.primary, fontWeight: FontWeight.w600)),
        )).toList()),
        const SizedBox(height: 14),
        SizedBox(width: double.infinity, child: ElevatedButton.icon(
          onPressed: onOpen,
          icon: const Icon(Icons.open_in_new, size: 16),
          label: const Text('Ouvrir sur Drive'),
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)), padding: const EdgeInsets.symmetric(vertical: 12), textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, fontFamily: 'Outfit')),
        )),
      ]),
    );
  }
}
