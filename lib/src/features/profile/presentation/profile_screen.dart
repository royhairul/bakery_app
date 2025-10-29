import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:bakery_app/src/shared/constant/color.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final supabase = Supabase.instance.client;
    final user = supabase.auth.currentUser;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Profil Saya'),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔹 Avatar dan Nama Pengguna (pakai icon sementara)
            CircleAvatar(
              radius: 45,
              backgroundColor: kColorPrimary.withOpacity(0.1),
              child: const Icon(
                TablerIcons.user,
                color: kColorPrimary,
                size: 45,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              user?.userMetadata?['display_name'] ??
                  user?.userMetadata?['full_name'] ??
                  'Nama Pengguna',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              user?.email ?? 'email@example.com',
              style: TextStyle(color: Colors.grey[600]),
            ),
            const SizedBox(height: 20),

            // 🔹 Menu Pengaturan
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
              color: Colors.grey[50],
              child: Column(
                children: [
                  _buildMenuItem(
                    icon: TablerIcons.user_edit,
                    title: 'Edit Profil',
                    onTap: () {
                      context.goNamed('profile-edit');
                    },
                  ),
                  _buildMenuItem(
                    icon: TablerIcons.lock,
                    title: 'Ubah Kata Sandi',
                    onTap: () {
                      // TODO: Tambahkan navigasi ke halaman ubah password
                    },
                  ),
                  _buildMenuItem(
                    icon: TablerIcons.logout,
                    title: 'Keluar',
                    color: Colors.red,
                    onTap: () async {
                      await supabase.auth.signOut();
                      context.goNamed('login'); // redirect ke halaman login
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? color,
  }) {
    return ListTile(
      leading: Icon(icon, color: color ?? kColorPrimary),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: color ?? Colors.black,
        ),
      ),
      trailing: const Icon(
        TablerIcons.chevron_right,
        size: 18,
        color: Colors.grey,
      ),
      onTap: onTap,
    );
  }
}
