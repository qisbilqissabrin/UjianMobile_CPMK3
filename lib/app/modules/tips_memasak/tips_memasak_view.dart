import 'package:flutter/material.dart';
import '../../widgets/custom_drawer.dart';

class TipsMemasakView extends StatelessWidget {
  const TipsMemasakView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tips Memasak')),
      drawer: const CustomDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assets/images/tips.jpg',
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              '🔥 Tips Memasak:\n\n'
              '1. Gunakan bahan segar untuk rasa terbaik.\n'
              '2. Jangan terlalu sering mengaduk saat menumis.\n'
              '3. Gunakan api kecil saat memasak santan agar tidak pecah.\n'
              '4. Cicipi masakan di setiap tahap untuk hasil sempurna!',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
