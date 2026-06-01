import 'package:flutter/material.dart';
import 'input_waste_screen.dart';
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7FAF5),
        elevation: 0,
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: NetworkImage(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuArEe5ZyGaVDm-zDnG2yB0j5tEGVY-_Klk7SHk70Zfv6w7n9chyXRdgrKvbWiEAn4y6JF8lAm7pmMiu--XUltuQux4Tvfj3y9tLyonKwIm807YVYzzvx1RTKcD35B9lz2lKjoT7OP3vo654ZQqsHrZjWtbfXasgr_6SjN8pei-Cm6euZRVoEB1U8W5aJjJpFQys-BHR1QEY1pJAzqXmX5j07lyUqbJXr6JrK51BW8XAzCTGiQCaEP69QpmtiVdwhYMAMl_LIMrfZb4K'
                  ),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Halo, Penyedia',
                  style: TextStyle(fontSize: 11, color: Color(0xFF3F4A3D)),
                ),
                Text(
                  'Andi Wijaya',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF191C1A)),
                ),
              ],
            )
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Color(0xFF006B23)),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Saldo JunksPoint Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF006B23),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF006B23).withOpacity(0.05),
                    blurRadius: 20,
                  )
                ],
              ),
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.account_balance_wallet_outlined, color: Colors.white, size: 20),
                          SizedBox(width: 8),
                          Text('Saldo JunksPoint', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            '4.850',
                            style: TextStyle(fontSize: 32, fontFamily: 'Hanken Grotesk', fontWeight: FontWeight.bold, color: Colors.white),
                          ),
                          SizedBox(width: 4),
                          Text('JP', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(height: 1, color: Colors.white.withOpacity(0.15)),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Setara Rp 48.500', style: TextStyle(color: Colors.white, fontSize: 12)),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white.withOpacity(0.2),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
                            ),
                            child: const Text('Tarik Saldo', style: TextStyle(fontWeight: FontWeight.bold)),
                          )
                        ],
                      )
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Quick Actions Block
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const InputWasteScreen(),
                        ),
                      );
                    },
                    child: Container(
                      height: 96,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1C8634),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.add_circle_outline, color: Colors.white, size: 28),
                          SizedBox(height: 8),
                          Text(
                            'Input Limbah Makanan',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: InkWell(
                    onTap: () {},
                    child: Container(
                      height: 96,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: const Color(0xFFBECABA)),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.history, color: Color(0xFF006B23), size: 28),
                          SizedBox(height: 8),
                          Text(
                            'Riwayat',
                            style: TextStyle(color: Color(0xFF006B23), fontWeight: FontWeight.bold, fontSize: 13),
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Transaksi Aktif Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Transaksi Aktif', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF191C1A))),
                TextButton(
                  onPressed: () {},
                  child: const Text('Lihat Semua', style: TextStyle(color: Color(0xFF006B23))),
                )
              ],
            ),
            const SizedBox(height: 10),

            // Transaction Cards
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: const Color(0xFF006B23).withOpacity(0.03), blurRadius: 20)
                ]
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 24,
                            backgroundColor: const Color(0xFFECEFEA),
                            child: const Icon(Icons.recycling, color: Color(0xFF006B23)),
                          ),
                          const SizedBox(width: 12),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Sisa Dapur Rumah Tangga', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                              Text('ID: #TRX-89210', style: TextStyle(color: Color(0xFF3F4A3D), fontSize: 11)),
                            ],
                          )
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(color: const Color(0xFFE1DFDC), borderRadius: BorderRadius.circular(30)),
                        child: const Text('Dijemput', style: TextStyle(color: Color(0xFF636360), fontSize: 11, fontWeight: FontWeight.w600)),
                      )
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.scale_outlined, size: 18, color: Color(0xFF3F4A3D)),
                          SizedBox(width: 4),
                          Text('5.0 Kg', style: TextStyle(fontSize: 12, color: Color(0xFF3F4A3D))),
                        ],
                      ),
                      const Row(
                        children: [
                          Icon(Icons.calendar_today_outlined, size: 18, color: Color(0xFF3F4A3D)),
                          SizedBox(width: 4),
                          Text('5.0 Kg', style: TextStyle(fontSize: 12, color: Color(0xFF3F4A3D))),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: 0.67,
                      backgroundColor: const Color(0xFFECEFEA),
                      valueColor: AlwaysStoppedAnimation<Color>(const Color(0xFF006B23)),
                      minHeight: 4,
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Bento Quick Tips Eco
            const Text('Tips Eco-Tech', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF191C1A))),
            const SizedBox(height: 14),
            SizedBox(
              height: 180,
              child: Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: const Color(0xFFE4E2DE), borderRadius: BorderRadius.circular(16)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Cara sortir plastik PET yang benar', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF1B1C1A))),
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: const Color(0xFF006B23),
                            child: const Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Expanded(
                  //   flex: 1,
                  //   child: Column(
                  //     children: [
                  //       Expanded(
                  //         child: Container(
                  //           padding: const EdgeInsets.all(12),
                  //           decoration: BoxDecoration(color: const Color(0xFFFFD9E1), borderRadius: BorderRadius.circular(16)),
                  //           child: const Row(
                  //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //             children: [
                  //               Text('Event: Penukaran Ganda', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF851C44))),
                  //               Icon(Icons.stars, color: Color(0xFF851C44)),
                  //             ],
                  //           ),
                  //         ),
                  //       ),
                  //       const SizedBox(height: 12),
                  //       // Expanded(
                  //       //   child: Container(
                  //       //     padding: const EdgeInsets.all(12),
                  //       //     decoration: BoxDecoration(color: const Color(0xFF93F998), borderRadius: BorderRadius.circular(16)),
                  //       //     child: const Row(
                  //       //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       //       children: [
                  //       //         Text('Cek Harga Hari Ini', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF002106))),
                  //       //         Icon(Icons.trending_up, color: Color(0xFF002106)),
                  //       //       ],
                  //       //     ),
                  //       //   ),
                  //       // ),
                  //     ],
                  //   ),
                  // ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}