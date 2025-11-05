import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../widgets/custom_drawer.dart';

class DetailResepView extends StatelessWidget {
  const DetailResepView({super.key});

  @override
  Widget build(BuildContext context) {
    // Ambil data resep yang dikirim dari HomeView
    final resep = Get.arguments ?? {'nama': 'Tidak diketahui', 'gambar': ''};

    return Scaffold(
      appBar: AppBar(title: Text(resep['nama'] ?? 'Detail Resep')),
      drawer: const CustomDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (resep['gambar'] != null && resep['gambar']!.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  resep['gambar']!,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              )
            else
              Container(
                height: 200,
                width: double.infinity,
                color: Colors.grey[300],
                child: const Icon(Icons.image_not_supported, size: 80),
              ),
            const SizedBox(height: 16),
            Text(
              resep['nama'] ?? '',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Bahan-bahan:\n'
              '- Daging sapi\n'
              '- Santan\n'
              '- Cabai merah\n'
              '- Serai\n'
              '\nLangkah-langkah:\n'
              '1. Tumis bumbu hingga harum.\n'
              '2. Masak daging hingga empuk.\n'
              '3. Tambahkan santan, aduk rata.\n'
              '4. Sajikan dengan nasi hangat.',
              textAlign: TextAlign.left,
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
