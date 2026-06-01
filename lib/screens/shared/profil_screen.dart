import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Akun Pengguna',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF191C1A),
          ),
        ),
        backgroundColor: const Color(0xFFF7FAF5),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Color(0xFF93000A)),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/login');
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // User identity card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF006B23).withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
                border: Border.all(color: const Color(0xFFECEFEA)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFF006B23).withOpacity(0.2), width: 2),
                      image: const DecorationImage(
                        image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuArEe5ZyGaVDm-zDnG2yB0j5tEGVY-_Klk7SHk70Zfv6w7n9chyXRdgrKvbWiEAn4y6JF8lAm7pmMiu--XUltuQux4Tvfj3y9tLyonKwIm807YVYzzvx1RTKcD35B9lz2lKjoT7OP3vo654ZQqsHrZjWtbfXasgr_6SjN8pei-Cm6euZRVoEB1U8W5aJjJpFQys-BHR1QEY1pJAzqXmX5j07lyUqbJXr6JrK51BW8XAzCTGiQCaEP69QpmtiVdwhYMAMl_LIMrfZb4K'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Andi Wijaya',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF191C1A),
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'ID ANGGOTA: JP-8921',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF006B23),
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'andi.wijaya@example.com',
                          style: TextStyle(
                            fontSize: 11,
                            color: const Color(0xFF191C1A).withOpacity(0.6),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Settings Section
            const Text(
              'Pengaturan Akun',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3F4A3D),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  _buildSettingTile(
                    Icons.person_outline,
                    'Ubah Profil',
                    'Ubah foto, email, dan nomor handphone',
                    () {},
                  ),
                  const Divider(height: 1, indent: 56),
                  _buildSettingTile(
                    Icons.notifications_none,
                    'Notifikasi',
                    'Kelola peringatan transaksi dan info poin',
                    () {},
                  ),
                  const Divider(height: 1, indent: 56),
                  _buildSettingTile(
                    Icons.security,
                    'Keamanan & Sandi',
                    'Perbarui password dan PIN transaksi',
                    () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Support & Info Section
            const Text(
              'Dukungan & Info',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3F4A3D),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  _buildSettingTile(
                    Icons.help_outline,
                    'Pusat Bantuan',
                    'Pertanyaan sering ditanyakan & Chat CS',
                    () {},
                  ),
                  const Divider(height: 1, indent: 56),
                  _buildSettingTile(
                    Icons.info_outline,
                    'Tentang JunksLab',
                    'Pelajari misi pengelolaan sisa pangan kami',
                    () {},
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Logout full button
            OutlinedButton.icon(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/login');
              },
              icon: const Icon(Icons.logout, color: Color(0xFF93000A), size: 18),
              label: const Text(
                'Keluar dari Akun',
                style: TextStyle(
                  color: Color(0xFF93000A),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: const BorderSide(color: Color(0xFFFFDAD6), width: 1.5),
                backgroundColor: const Color(0xFFFFDAD6).withOpacity(0.1),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingTile(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF006B23).withOpacity(0.05),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: const Color(0xFF006B23), size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF191C1A)),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 11, color: Color(0xFF6F7A6C)),
      ),
      trailing: const Icon(Icons.chevron_right, color: Color(0xFFBECABA), size: 20),
      onTap: onTap,
    );
  }
}