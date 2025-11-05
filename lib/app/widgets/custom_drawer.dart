import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_pages.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.orange),
            child: Center(
              child: Text(
                'Menu Resep Makanan',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () => Get.toNamed(Routes.home),
          ),
          ListTile(
            leading: const Icon(Icons.food_bank),
            title: const Text('Tips Memasak'),
            onTap: () => Get.toNamed(Routes.tipsMemasak),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Tentang Chef'),
            onTap: () => Get.toNamed(Routes.tentangChef),
          ),
          ListTile(
            leading: const Icon(Icons.contact_page),
            title: const Text('Kontak Chef'),
            onTap: () => Get.toNamed(Routes.kontakChef),
          ),
        ],
      ),
    );
  }
}
