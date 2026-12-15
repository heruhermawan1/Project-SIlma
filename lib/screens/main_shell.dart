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
  final bool isMitra;
  const MainShell({super.key, this.isMitra = false});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  late bool _isMitra;

  @override
  void initState() {
    super.initState();
    _isMitra = widget.isMitra;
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

  List<Widget> get _mitraScreens => [
    _MitraRingkasanScreen(onSwitchToPlayer: _switchToPlayer),
    const KelolaSlotScreen(),
    const PesananScreen(),
    const MitraPengaturanScreen(),
  ];

  void _switchToPlayer() {
    setState(() {
      _isMitra = false;
      _currentIndex = 0;
    });
  }

  void _switchToMitra() {
    setState(() {
      _isMitra = true;
      _currentIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = _isMitra ? _mitraScreens : _playerScreens;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: IndexedStack(index: _currentIndex, children: screens),
      bottomNavigationBar: SilmaBottomNav(
        currentIndex: _currentIndex,
        isMitra: _isMitra,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    if (_isMitra) {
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
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            'MYSILMA MITRA',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        SizedBox(width: 6),
                        _PbsiBadge(),
                      ],
                    ),
                    Text(
                      'GOR Cilandak Sport Center',
                      style: TextStyle(fontSize: 11, color: AppColors.textGrey),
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
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: _switchToPlayer,
              child: const CircleAvatar(
                radius: 16,
                backgroundImage: null,
                backgroundColor: AppColors.greenLight,
                child: Icon(Icons.person, color: AppColors.primary, size: 18),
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
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'MySILMA',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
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
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: GestureDetector(
            onTap: () => _showProfileMenu(),
            child: const CircleAvatar(
              radius: 16,
              backgroundColor: AppColors.greenLight,
              child: Icon(Icons.person, color: AppColors.primary, size: 18),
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
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.borderGrey,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            const CircleAvatar(
              radius: 32,
              backgroundColor: AppColors.greenLight,
              child: Icon(Icons.person, color: AppColors.primary, size: 36),
            ),
            const SizedBox(height: 8),
            const Text(
              'Fajar Pratama',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const Text(
              '@fajar.smash • PB Garuda Smashers',
              style: TextStyle(fontSize: 12, color: AppColors.textGrey),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(
                Icons.person_outline,
                color: AppColors.primary,
              ),
              title: const Text('Profil Atlet'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProfilScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.business_outlined,
                color: AppColors.primary,
              ),
              title: const Text('Mode GOR Mitra'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 14),
              onTap: () {
                Navigator.pop(context);
                _switchToMitra();
              },
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: AppColors.redAccent),
              title: const Text(
                'Keluar',
                style: TextStyle(color: AppColors.redAccent),
              ),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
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

// ───────── PBSI badge widget ─────────
class _PbsiBadge extends StatelessWidget {
  const _PbsiBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.greenLight,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.primary.withOpacity(0.4)),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified, color: AppColors.primary, size: 10),
          SizedBox(width: 2),
          Text(
            'PBSI',
            style: TextStyle(
              fontSize: 9,
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

// ───────── Mitra Ringkasan screen ─────────
class _MitraRingkasanScreen extends StatelessWidget {
  final VoidCallback onSwitchToPlayer;
  const _MitraRingkasanScreen({required this.onSwitchToPlayer});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Summary banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Ringkasan Hari Ini',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _statBox('Booking\nMasuk', '17', Colors.white),
                    _dividerW(),
                    _statBox('Slot\nTersedia', '8', Colors.white70),
                    _dividerW(),
                    _statBox(
                      'Omset\nHari Ini',
                      'Rp 3,45Jt',
                      AppColors.goldAccent,
                    ),
                    _dividerW(),
                    _statBox('Okupansi', '87.5%', AppColors.accent),
                  ],
                ),
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: 0.875,
                    backgroundColor: Colors.white24,
                    valueColor: const AlwaysStoppedAnimation(AppColors.accent),
                    minHeight: 6,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          // Quick actions
          const Text(
            'Aksi Cepat',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _quickCard(
                  context,
                  Icons.add_circle_outline,
                  'Buka Slot\nManual',
                  AppColors.primary,
                  () {},
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _quickCard(
                  context,
                  Icons.lock_outline,
                  'Kunci\nLapangan',
                  AppColors.orangeAccent,
                  () {},
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _quickCard(
                  context,
                  Icons.local_offer_outlined,
                  'Promo\nKilat',
                  AppColors.accent,
                  () {},
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _quickCard(
                  context,
                  Icons.bar_chart_outlined,
                  'Laporan\nLengkap',
                  AppColors.greenBadge,
                  () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Recent bookings
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Booking Terbaru',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              Text(
                'Lihat Semua',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...List.generate(4, (i) => _bookingItem(context, i)),
          const SizedBox(height: 14),
          // Switch to player
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onSwitchToPlayer,
              icon: const Icon(
                Icons.swap_horiz_outlined,
                color: AppColors.primary,
              ),
              label: const Text(
                'Beralih ke Mode Pemain',
                style: TextStyle(color: AppColors.primary),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.primary),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statBox(String label, String value, Color valueColor) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white70, fontSize: 9),
        ),
      ],
    );
  }

  Widget _dividerW() {
    return Container(width: 1, height: 36, color: Colors.white24);
  }

  Widget _quickCard(
    BuildContext context,
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bookingItem(BuildContext context, int i) {
    final names = [
      'Hendra Setiawan',
      'Fajar Praeyco',
      'Komunitas PB Garuda',
      'Siti Rahma',
    ];
    final courts = ['Lapangan 1', 'Lapangan 2', 'Lapangan 3', 'Lapangan 4'];
    final times = ['19:00–21:00', '20:00–22:00', '08:00–10:00', '14:00–16:00'];
    final prices = ['Rp 150.000', 'Rp 170.000', 'Rp 130.000', 'Rp 130.000'];
    final statuses = ['Menunggu', 'Siap Main', 'Selesai', 'Siap Main'];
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
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 4),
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
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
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
