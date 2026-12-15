import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';

class MitraPengaturanScreen extends StatefulWidget {
  const MitraPengaturanScreen({super.key});

  @override
  State<MitraPengaturanScreen> createState() =>
      _MitraPengaturanScreenState();
}

class _MitraPengaturanScreenState extends State<MitraPengaturanScreen> {
  bool _isOpen = true;
  bool _notifWhatsapp = true;
  bool _lampuOtomatis = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildGorHeader(),
            const SizedBox(height: 10),
            _buildKeuangan(context),
            const SizedBox(height: 10),
            _buildFasilitasLapangan(context),
            const SizedBox(height: 10),
            _buildOperasional(context),
            const SizedBox(height: 10),
            _buildBantuanLegalitas(context),
            const SizedBox(height: 10),
            _buildLogout(context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildGorHeader() {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  width: 70,
                  height: 70,
                  color: AppColors.primaryDark,
                  child: const Center(
                    child: Icon(Icons.sports_tennis,
                        color: Colors.white38, size: 36),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.goldAccent,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text('★ MITRA PBSI GOLD',
                              style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87)),
                        ),
                        const SizedBox(width: 6),
                        const Row(
                          children: [
                            Icon(Icons.star,
                                color: AppColors.goldAccent, size: 11),
                            Text(' 4.9 (1.2k)',
                                style: TextStyle(
                                    fontSize: 10,
                                    color: AppColors.textGrey)),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Text('GOR Cilandak Sport Center',
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark)),
                    const Text(
                        'Jl. TB Simatupang No. 18, Cilandak,\nJaksel',
                        style: TextStyle(
                            fontSize: 11, color: AppColors.textGrey)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _isOpen
                      ? AppColors.greenBadge
                      : AppColors.redAccent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                _isOpen ? 'Buka Sekarang' : 'Tutup',
                style: TextStyle(
                    fontSize: 12,
                    color: _isOpen
                        ? AppColors.greenBadge
                        : AppColors.redAccent,
                    fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: 4),
              const Text('07:00 - 23:00 WIB',
                  style: TextStyle(
                      fontSize: 11, color: AppColors.textGrey)),
              const SizedBox(width: 6),
              const Text('Menerima pemesanan publik & sparring',
                  style: TextStyle(
                      fontSize: 10, color: AppColors.textGrey)),
              const Spacer(),
              Switch(
                value: _isOpen,
                onChanged: (v) => setState(() => _isOpen = v),
                activeColor: AppColors.primary,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildKeuangan(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('KEUANGAN SILMAPAY MERCHANT',
                  style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10,
                      fontWeight: FontWeight.w600)),
              Text('Auto-Settlement',
                  style: TextStyle(
                      color: Colors.white70, fontSize: 10)),
            ],
          ),
          const SizedBox(height: 10),
          const Text('● Saldo Tersedia Siap Cair',
              style: TextStyle(color: Colors.white70, fontSize: 10)),
          Row(
            children: [
              const Text('Rp 12.850.000',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold)),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Proses tarik saldo...'),
                      backgroundColor: AppColors.greenBadge,
                    ),
                  );
                },
                icon: const Icon(Icons.flash_on, size: 14),
                label: const Text('Tarik Kilat'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  textStyle: const TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
          const Text(
              'Next booking 48 jam terakhir • Gratis h tanpa potongan',
              style: TextStyle(color: Colors.white70, fontSize: 10)),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.account_balance_outlined,
                      color: Colors.white70, size: 14),
                  SizedBox(width: 6),
                  Text('BCA ••••• 4821  s.n PT Cilandak Sport',
                      style: TextStyle(
                          color: Colors.white, fontSize: 11)),
                  Spacer(),
                  Icon(Icons.arrow_forward_ios,
                      color: Colors.white54, size: 12),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFasilitasLapangan(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.sports_tennis,
                  size: 14, color: AppColors.primary),
              SizedBox(width: 6),
              Text('FASILITAS & LAPANGAN',
                  style: TextStyle(
                      fontSize: 10,
                      color: AppColors.textGrey,
                      fontWeight: FontWeight.w600)),
              Spacer(),
              Text('4 Court Terdaftar',
                  style: TextStyle(
                      fontSize: 10, color: AppColors.textGrey)),
            ],
          ),
          const SizedBox(height: 10),
          _menuRow(context, 'Pengaturan QRIS Merchant & Pajak (PB1)',
              'QRIS Statis Meja Kasir, Faktur Otomatis, PB1 10%',
              Icons.qr_code_2_outlined),
          const Divider(height: 20, indent: 46),
          _menuRow(context, 'Daftar & Spesifikasi Lapangan',
              null, Icons.grid_view_outlined,
              badges: ['3 Vinyl Taraflex', '1 Parquet']),
          const Divider(height: 20, indent: 46),
          _menuRow(context, 'Tarif & Skema Biaya Sewa',
              'Reguler Rp 60rb • Prime-Sime-mal',
              Icons.attach_money_outlined),
        ],
      ),
    );
  }

  Widget _buildOperasional(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.settings_outlined,
                  size: 14, color: AppColors.primary),
              SizedBox(width: 6),
              Text('OPERASIONAL & SMART COURT',
                  style: TextStyle(
                      fontSize: 10,
                      color: AppColors.textGrey,
                      fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 10),
          _menuRow(context, 'Kebijakan Reschedule & Ketunda',
              'Fleksibel hingga 4 jam, 2 hari sebelum jadwal yg ma',
              Icons.policy_outlined),
          const Divider(height: 20, indent: 46),
          _menuRow(context, 'Akses Operator Kasir & Staf',
              'Role Staf Pagi, Sore & Penjaga Lapangan',
              Icons.people_outline, badge: '3 Aktif'),
          const Divider(height: 20, indent: 46),
          Row(
            children: [
              const Icon(Icons.lightbulb_outline,
                  size: 20, color: AppColors.primary),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text('Otomatisasi Lampu Lapang:',
                            style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: AppColors.textDark)),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.greenBadge,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text('CONNECTED',
                              style: TextStyle(
                                  fontSize: 8, color: Colors.white)),
                        ),
                      ],
                    ),
                    const Text(
                        'Lampu nyala otomatis 5 mnt sebelum kick-off',
                        style: TextStyle(
                            fontSize: 11,
                            color: AppColors.textGrey)),
                  ],
                ),
              ),
              Switch(
                value: _lampuOtomatis,
                onChanged: (v) =>
                    setState(() => _lampuOtomatis = v),
                activeColor: AppColors.primary,
                materialTapTargetSize:
                    MaterialTapTargetSize.shrinkWrap,
              ),
            ],
          ),
          const Divider(height: 20, indent: 46),
          Row(
            children: [
              const Icon(Icons.notifications_outlined,
                  size: 20, color: AppColors.primary),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Notifikasi WhatsApp & Push',
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textDark)),
                    Text(
                        'Kirim bukti booking & invoice instan ke pemain',
                        style: TextStyle(
                            fontSize: 11,
                            color: AppColors.textGrey)),
                  ],
                ),
              ),
              Switch(
                value: _notifWhatsapp,
                onChanged: (v) =>
                    setState(() => _notifWhatsapp = v),
                activeColor: AppColors.primary,
                materialTapTargetSize:
                    MaterialTapTargetSize.shrinkWrap,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBantuanLegalitas(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.help_outline,
                  size: 14, color: AppColors.primary),
              SizedBox(width: 6),
              Text('BANTUAN & LEGALITAS',
                  style: TextStyle(
                      fontSize: 10,
                      color: AppColors.textGrey,
                      fontWeight: FontWeight.w600)),
            ],
          ),
          const SizedBox(height: 10),
          _menuRow(context, 'Pusat Bantuan Mitra GOR',
              'Hubungi Dedicated Key Account Manager',
              Icons.headset_mic_outlined),
          const Divider(height: 20, indent: 46),
          _menuRow(context, 'Buku Panduan Standar BWF / PBSI',
              'Regulasi jarak net, pencahayaan, & taraflex',
              Icons.menu_book_outlined, trailingIcon: Icons.download_outlined),
        ],
      ),
    );
  }

  Widget _menuRow(BuildContext context, String title, String? sub,
      IconData icon,
      {String? badge,
      List<String>? badges,
      IconData? trailingIcon}) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(title),
            backgroundColor: AppColors.primary,
          ),
        );
      },
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.greenLight,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: AppColors.primary, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textDark)),
                if (sub != null)
                  Text(sub,
                      style: const TextStyle(
                          fontSize: 11, color: AppColors.textGrey),
                      overflow: TextOverflow.ellipsis),
                if (badges != null)
                  Row(
                    children: badges
                        .map((b) => Container(
                              margin: const EdgeInsets.only(
                                  right: 6, top: 2),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: AppColors.greenLight,
                                borderRadius:
                                    BorderRadius.circular(6),
                              ),
                              child: Text(b,
                                  style: const TextStyle(
                                      fontSize: 9,
                                      color: AppColors.primary)),
                            ))
                        .toList(),
                  ),
              ],
            ),
          ),
          if (badge != null)
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.greenLight,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(badge,
                  style: const TextStyle(
                      fontSize: 10, color: AppColors.primary)),
            ),
          const SizedBox(width: 6),
          Icon(trailingIcon ?? Icons.arrow_forward_ios,
              size: 14, color: AppColors.textGrey),
        ],
      ),
    );
  }

  Widget _buildLogout(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => _showLogoutDialog(context),
              icon: const Icon(Icons.logout, size: 16),
              label: const Text('Keluar Akun Mitra'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.redAccent,
                side: const BorderSide(color: AppColors.redAccent),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                textStyle: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.verified_outlined,
                  size: 12, color: AppColors.primary),
              SizedBox(width: 4),
              Text('MySILMA Court Partner Engine v2.4.0',
                  style: TextStyle(
                      fontSize: 10, color: AppColors.textGrey)),
            ],
          ),
          const Text('Terintegrasi PBSI District Council DKI Jakarta',
              style:
                  TextStyle(fontSize: 9, color: AppColors.textGrey)),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Keluar Akun Mitra?'),
        content: const Text(
            'Anda akan keluar dari akun GOR Cilandak Sport Center.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (_) => false,
              );
            },
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.redAccent),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
  }
}
