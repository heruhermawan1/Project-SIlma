import 'package:flutter/material.dart';
import '../widgets/bottom_nav.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';
import 'booking_screen.dart';
import 'mabar_screen.dart';
import 'jadwal_screen.dart';
import 'profil_screen.dart';
import 'kelola_slot_screen.dart';
import 'pesanan_screen.dart';
import 'mitra_pengaturan_screen.dart';
import 'login_screen.dart';

class MainShell extends StatefulWidget {
  final bool isAdmin;

  const MainShell({
    super.key,
    this.isAdmin = false,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  late bool _isAdmin;

  @override
  void initState() {
    super.initState();
    _isAdmin = widget.isAdmin;
  }

  List<Widget> get _playerScreens => [
        HomeScreen(
          onBookingTap: () => setState(() => _currentIndex = 1),
          onMabarTap: () => setState(() => _currentIndex = 2),
          onJadwalTap: () => setState(() => _currentIndex = 3),
        ),
        const BookingScreen(),
        const MabarScreen(),
        const JadwalScreen(),
      ];

  List<Widget> get _adminScreens => [
        _AdminDashboardScreen(
          onNavigate: (index) {
            setState(() => _currentIndex = index);
          },
        ),
        const KelolaSlotScreen(),
        const PesananScreen(),
        const MitraPengaturanScreen(),
      ];

  @override
  Widget build(BuildContext context) {
    final screens = _isAdmin ? _adminScreens : _playerScreens;

    return Scaffold(
      backgroundColor: AppColors.background,

      // AppBar putih disembunyikan hanya di Beranda pemain.
      appBar: (!_isAdmin && _currentIndex == 0)
          ? null
          : _buildAppBar(),

      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),

      bottomNavigationBar: SilmaBottomNav(
        currentIndex: _currentIndex,
        isMitra: _isAdmin,
        onTap: (i) {
          setState(() {
            _currentIndex = i;
          });
        },
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    if (_isAdmin) {
      return AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.admin_panel_settings,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 8),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'ADMIN GOR',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    Text(
                      'GOR Bintara Sport Center',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.textGrey,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(
                  Icons.notifications_outlined,
                  color: AppColors.textDark,
                ),
                onPressed: () {},
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.redAccent,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          const Padding(
            padding: EdgeInsets.only(right: 12),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: AppColors.greenLight,
              child: Icon(
                Icons.person,
                color: AppColors.primary,
                size: 18,
              ),
            ),
          ),
        ],
      );
    }

    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.sports_tennis,
                color: Colors.white,
                size: 18,
              ),
            ),
            const SizedBox(width: 8),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'MySILMA',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 10,
                        color: AppColors.textGrey,
                      ),
                      Text(
                        'Kota Bekasi ▾',
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.textGrey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(
            Icons.notifications_outlined,
            color: AppColors.textDark,
          ),
          onPressed: () {},
        ),
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: GestureDetector(
            onTap: _showProfileMenu,
            child: const CircleAvatar(
              radius: 16,
              backgroundColor: AppColors.greenLight,
              child: Icon(
                Icons.person,
                color: AppColors.primary,
                size: 18,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _showProfileMenu() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 32,
              backgroundColor: AppColors.greenLight,
              child: Icon(
                Icons.person,
                color: AppColors.primary,
                size: 36,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Djoko Fezattirta',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              '@djoko.smash • PB Garuda Smashers',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textGrey,
              ),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(
                Icons.person_outline,
                color: AppColors.primary,
              ),
              title: const Text('Profil Atlet'),
              trailing: const Icon(
                Icons.arrow_forward_ios,
                size: 14,
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ProfilScreen(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.logout,
                color: AppColors.redAccent,
              ),
              title: const Text(
                'Keluar',
                style: TextStyle(
                  color: AppColors.redAccent,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoginScreen(),
                  ),
                  (_) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// DASHBOARD ADMIN GOR
// ==========================================

class _AdminDashboardScreen extends StatelessWidget {
  final Function(int) onNavigate;

  const _AdminDashboardScreen({
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  AppColors.primary,
                  AppColors.primaryDark,
                ],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Dashboard Admin GOR',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Ringkasan aktivitas operasional hari ini',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _statBox('Booking Masuk', '17'),
                    _dividerW(),
                    _statBox('Slot Tersedia', '8'),
                    _dividerW(),
                    _statBox('Omzet', 'Rp 3,45 Jt'),
                  ],
                ),
                const SizedBox(height: 18),
                const Text(
                  'Okupansi Lapangan 87,5%',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 7),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: const LinearProgressIndicator(
                    value: 0.875,
                    backgroundColor: Colors.white24,
                    valueColor: AlwaysStoppedAnimation(
                      AppColors.accent,
                    ),
                    minHeight: 7,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Menu Administrasi',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _menuCard(
                  Icons.sports_tennis,
                  'Kelola\nLapangan',
                  AppColors.primary,
                  () => onNavigate(1),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _menuCard(
                  Icons.receipt_long_outlined,
                  'Pesanan\nBooking',
                  AppColors.orangeAccent,
                  () => onNavigate(2),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _menuCard(
                  Icons.settings_outlined,
                  'Pengaturan\nGOR',
                  AppColors.accent,
                  () => onNavigate(3),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Booking Terbaru',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              TextButton(
                onPressed: () => onNavigate(2),
                child: const Text(
                  'Lihat Semua',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          ...List.generate(4, (i) => _bookingItem(i)),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _statBox(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 9,
          ),
        ),
      ],
    );
  }

  Widget _dividerW() {
    return Container(
      width: 1,
      height: 35,
      color: Colors.white24,
    );
  }

  Widget _menuCard(
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withOpacity(0.3),
          ),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 25),
            const SizedBox(height: 7),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bookingItem(int i) {
    final names = [
      'Hendra Setiawan',
      'Fajar Praeyco',
      'Komunitas PB Garuda',
      'Siti Rahma',
    ];

    final courts = [
      'Lapangan 1',
      'Lapangan 2',
      'Lapangan 3',
      'Lapangan 4',
    ];

    final times = [
      '19:00–21:00',
      '20:00–22:00',
      '08:00–10:00',
      '14:00–16:00',
    ];

    final prices = [
      'Rp 150.000',
      'Rp 170.000',
      'Rp 130.000',
      'Rp 130.000',
    ];

    final statuses = [
      'Menunggu',
      'Siap Main',
      'Selesai',
      'Siap Main',
    ];

    final statusColors = [
      AppColors.goldAccent,
      AppColors.greenBadge,
      AppColors.textGrey,
      AppColors.greenBadge,
    ];

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 4,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.greenLight,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                names[i].substring(0, 2).toUpperCase(),
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  names[i],
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  '${courts[i]} • ${times[i]}',
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.textGrey,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                prices[i],
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 6,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: statusColors[i].withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  statuses[i],
                  style: TextStyle(
                    fontSize: 9,
                    color: statusColors[i],
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}