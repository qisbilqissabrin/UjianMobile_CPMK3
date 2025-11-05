import 'package:flutter/material.dart';
import '../../widgets/custom_drawer.dart';

class KontakChefView extends StatelessWidget {
  const KontakChefView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kontak Chef')),
      drawer: const CustomDrawer(),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.phone, size: 30),
            SizedBox(height: 8),
            Text('Telepon: +62 812-3456-7890'),
            SizedBox(height: 16),
            Icon(Icons.email, size: 30),
            SizedBox(height: 8),
            Text('Email: chef.rani@gmail.com'),
            SizedBox(height: 16),
            Icon(Icons.location_on, size: 30),
            SizedBox(height: 8),
            Text('Lokasi: Bandung, Indonesia'),
          ],
        ),
      ),
    );
  }
}
