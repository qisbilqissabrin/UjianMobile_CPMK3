import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/app_pages.dart';
import '../../widgets/custom_drawer.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  final List<Map<String, String>> resepList = const [
    {'nama': 'Rendang Padang', 'gambar': 'assets/images/RendangPadang.jpg'},
    {'nama': 'Sate Ayam Madura', 'gambar': 'assets/images/SateAyamMadura.jpg'},
    {'nama': 'Gudeg Jogja', 'gambar': 'assets/images/GudegJogja.jpg'},
    {'nama': 'Pempek Palembang', 'gambar': 'assets/images/PempekPalembang.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kumpulan Resep Tradisional')),
      drawer: const CustomDrawer(),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
        itemCount: resepList.length,
        itemBuilder: (context, index) {
          final resep = resepList[index];
          return GestureDetector(
            onTap: () => Get.toNamed(Routes.detailResep,
                arguments: resep), // kirim data resep
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12)),
                      child: Image.asset(resep['gambar']!,
                        fit: BoxFit.cover, width: double.infinity),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      resep['nama']!,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
