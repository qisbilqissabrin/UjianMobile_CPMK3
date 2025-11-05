import 'package:flutter/material.dart';
import '../../widgets/custom_drawer.dart';

class TentangChefView extends StatelessWidget {
  const TentangChefView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Chef')),
      drawer: const CustomDrawer(),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/profile.jpg'),
            ),
            const SizedBox(height: 16),
            const Text(
              'Chef Rani Andini',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Chef spesialis masakan nusantara dengan pengalaman 10 tahun '
              'di berbagai restoran tradisional di Indonesia. '
              'Filosofi memasaknya adalah "memasak dengan hati, untuk rasa yang tak terlupakan."',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
