import 'package:flutter/material.dart';
import 'package:fundamentals/components/custom_appbar.dart';
import '../components/profile_header.dart';
import '../components/custom_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(title: "Home Page"),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Profile
            const ProfileHeader(
              name: "Zunn",
              email: "zunn@example.com",
              imageUrl: "https://i.pravatar.cc/150?img=3",
            ),

            const SizedBox(height: 10),

            // Cards Section
            CustomCard(
              title: "Second Page",
              subtitle: "Telusuri halaman kedua",
              icon: Icons.last_page,
              onTap: () {
                Navigator.pushNamed(context, '/second');
              },
            ),
            CustomCard(
              title: "My Orders",
              subtitle: "Lihat riwayat pesanan kamu",
              icon: Icons.shopping_bag,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Buka My Orders")),
                );
              },
            ),
            CustomCard(
              title: "Notifications",
              subtitle: "Cek semua notifikasi terbaru",
              icon: Icons.notifications,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Buka Notifications")),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
