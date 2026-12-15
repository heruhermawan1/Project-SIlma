import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class PesananScreen extends StatefulWidget {
  const PesananScreen({super.key});

  @override
  State<PesananScreen> createState() => _PesananScreenState();
}

class _PesananScreenState extends State<PesananScreen> {
  int _selectedTab = 0;
  final _tabs = ['Menunggu', 'Siap Main', 'Selesai'];
  final _tabCounts = [3, 14, 42];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          _buildHeader(),
          _buildSearch(),
          _buildFilters(),
          _buildTabs(),
          Expanded(child: _buildPesananList(context)),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(context),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.circle,
                        color: AppColors.accent, size: 8),
                    SizedBox(width: 4),
                    Text('LIVE SHIFT OPERASIONAL',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.summarize_outlined,
                    size: 12, color: Colors.white),
                label: const Text('Rekap',
                    style: TextStyle(
                        fontSize: 11, color: Colors.white)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white54),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text('Kelola Reservasi Masuk',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold)),
          const Text(
              'Pantau verifikasi slot, check-in di lokasi,\ndan mutasi sewa',
              style: TextStyle(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 14),
          Row(
            children: [
              _headerStat('PERLU REVIEW', '3 Reservasi',
                  AppColors.goldAccent),
              const SizedBox(width: 20),
              _headerStat('SIAP MAIN', '14 Slot', Colors.white),
              const SizedBox(width: 20),
              _headerStatSmall('EST. OMSET HARI\nINI', 'Rp 3,45Jt'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _headerStat(String label, String value, Color valueColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                color: Colors.white70, fontSize: 9)),
        Text(value,
            style: TextStyle(
                color: valueColor,
                fontSize: 18,
                fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _headerStatSmall(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                color: Colors.white70, fontSize: 9)),
        Text(value,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Cari pemesan, #ID booking, atau lapangan...',
          hintStyle:
              const TextStyle(fontSize: 12, color: AppColors.textGrey),
          prefixIcon: const Icon(Icons.search,
              color: AppColors.textGrey, size: 20),
          filled: true,
          fillColor: AppColors.white,
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide:
                  const BorderSide(color: AppColors.borderGrey)),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide:
                  const BorderSide(color: AppColors.borderGrey)),
          contentPadding: const EdgeInsets.symmetric(
              horizontal: 14, vertical: 10),
        ),
      ),
    );
  }

  Widget _buildFilters() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.borderGrey),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.calendar_today_outlined,
                            size: 12, color: AppColors.textGrey),
                        SizedBox(width: 4),
                        Text('Semua Tanggal',
                            style: TextStyle(
                                fontSize: 11,
                                color: AppColors.textDark)),
                      ],
                    ),
                    Icon(Icons.arrow_drop_down,
                        color: AppColors.textGrey),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.borderGrey),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.payment_outlined,
                            size: 12, color: AppColors.textGrey),
                        SizedBox(width: 4),
                        Text('Metode: Semua',
                            style: TextStyle(
                                fontSize: 11,
                                color: AppColors.textDark)),
                      ],
                    ),
                    Icon(Icons.arrow_drop_down,
                        color: AppColors.textGrey),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.borderGrey),
            ),
            child: const Row(
              children: [
                Icon(Icons.tune_outlined,
                    size: 14, color: AppColors.textGrey),
                SizedBox(width: 4),
                Text('Filt',
                    style: TextStyle(
                        fontSize: 11, color: AppColors.textDark)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      color: AppColors.white,
      child: Row(
        children: List.generate(_tabs.length, (i) {
          final sel = i == _selectedTab;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedTab = i),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: sel
                          ? AppColors.primary
                          : Colors.transparent,
                      width: 2,
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(_tabs[i],
                        style: TextStyle(
                            fontSize: 13,
                            color: sel
                                ? AppColors.primary
                                : AppColors.textGrey,
                            fontWeight: sel
                                ? FontWeight.bold
                                : FontWeight.normal)),
                    if (i == 0) ...[
                      const SizedBox(width: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 1),
                        decoration: const BoxDecoration(
                          color: AppColors.redAccent,
                          shape: BoxShape.circle,
                        ),
                        child: Text('${_tabCounts[i]}',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.bold)),
                      ),
                    ] else ...[
                      const SizedBox(width: 4),
                      Text('${_tabCounts[i]}',
                          style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textGrey)),
                    ],
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildPesananList(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        _pesananCard(context),
        const SizedBox(height: 10),
        _buildEmptySlot(),
      ],
    );
  }

  Widget _pesananCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: const Border(
          left: BorderSide(color: AppColors.orangeAccent, width: 4),
        ),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8)
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('#SILMA-20241024-8930  Lapangan 3',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textDark)),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.goldAccent.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                            color: AppColors.goldAccent
                                .withOpacity(0.5)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.warning_amber_outlined,
                              size: 10,
                              color: AppColors.goldAccent),
                          SizedBox(width: 3),
                          Text('Perlu Validasi',
                              style: TextStyle(
                                  fontSize: 9,
                                  color: AppColors.goldAccent,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceGrey,
                    borderRadius: BorderRadius.circular(10),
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
                        child: const Icon(Icons.person_outline,
                            color: AppColors.primary, size: 20),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: const [
                            Text('Besok, 20:00 – 22:00 WIB',
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.textDark)),
                            Text(
                                'Lapangan Standar • Karpet Vinyl Hijau',
                                style: TextStyle(
                                    fontSize: 10,
                                    color: AppColors.textGrey)),
                          ],
                        ),
                      ),
                      const Text('2 Jam Main',
                          style: TextStyle(
                              fontSize: 11,
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text('HS',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Text('Hendra Setiawan',
                                  style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textDark)),
                              SizedBox(width: 6),
                              Text('PB Garuda',
                                  style: TextStyle(
                                      fontSize: 10,
                                      color: AppColors.primary)),
                            ],
                          ),
                          const Text(
                              '0813-8821-44xx • Transfer Bank BCA',
                              style: TextStyle(
                                  fontSize: 10,
                                  color: AppColors.textGrey)),
                        ],
                      ),
                    ),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('Total Tagihan',
                            style: TextStyle(
                                fontSize: 9,
                                color: AppColors.textGrey)),
                        Text('Rp 150.000',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {},
                  child: const Row(
                    children: [
                      Icon(Icons.receipt_outlined,
                          size: 14, color: AppColors.orangeAccent),
                      SizedBox(width: 6),
                      Text('Bukti transfer tertunggu',
                          style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textDark)),
                      Spacer(),
                      Text('Lihat Bukti',
                          style: TextStyle(
                              fontSize: 12,
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                              'Booking ditolak & notifikasi dikirim'),
                          backgroundColor: AppColors.redAccent,
                        ),
                      );
                    },
                    icon: const Icon(Icons.close, size: 14),
                    label: const Text('Tolak / Chat'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.redAccent,
                      side: const BorderSide(
                          color: AppColors.redAccent),
                      padding: const EdgeInsets.symmetric(
                          vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                              'Booking diterima! Konfirmasi dikirim ke pemesan'),
                          backgroundColor: AppColors.greenBadge,
                        ),
                      );
                    },
                    icon: const Icon(Icons.check_circle_outline,
                        size: 14),
                    label: const Text('Terima Booking'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                      textStyle: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptySlot() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Center(
        child: Text('Tidak ada pesanan lain yang menunggu',
            style: TextStyle(
                fontSize: 13, color: AppColors.textGrey)),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 24),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Export Excel berhasil'),
                    backgroundColor: AppColors.primary,
                  ),
                );
              },
              icon: const Icon(Icons.table_chart_outlined,
                  size: 14, color: AppColors.greenBadge),
              label: const Text('Export Excel (XLS)',
                  style: TextStyle(
                      fontSize: 12, color: AppColors.textDark)),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.borderGrey),
                padding: const EdgeInsets.symmetric(vertical: 10),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Rekap PDF shift digenerate'),
                    backgroundColor: AppColors.primary,
                  ),
                );
              },
              icon: const Icon(Icons.picture_as_pdf_outlined,
                  size: 14, color: AppColors.redAccent),
              label: const Text('Rekap PDF Shift',
                  style: TextStyle(
                      fontSize: 12, color: AppColors.textDark)),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.borderGrey),
                padding: const EdgeInsets.symmetric(vertical: 10),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
