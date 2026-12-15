import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class AkademiScreen extends StatefulWidget {
  const AkademiScreen({super.key});

  @override
  State<AkademiScreen> createState() => _AkademiScreenState();
}

class _AkademiScreenState extends State<AkademiScreen> {
  int _selectedFilter = 0;
  final _filters = ['Semua Program', 'Kelas Anak/Junior', 'Dewasa Pemula'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            _buildSearch(),
            _buildFilterChips(),
            _buildFeaturedMasterclass(context),
            _buildCoaches(context),
            _buildBulananProgram(context),
            _buildFreeAssessment(context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
        onPressed: () => Navigator.pop(context),
      ),
      title: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: AppColors.greenLight,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.school_outlined,
                color: AppColors.primary, size: 16),
          ),
          const SizedBox(width: 8),
          const Text('Akademi',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.share_outlined, color: AppColors.textDark),
          onPressed: () {},
        ),
        const Padding(
          padding: EdgeInsets.only(right: 12),
          child: CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.greenLight,
            child: Icon(Icons.person, color: AppColors.primary, size: 18),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text('PRO CERTIFIED',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.greenLight,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text('★ Terakreditasi BWF',
                    style: TextStyle(
                        fontSize: 9, color: AppColors.primary)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Akademi & Pelatihan\nBulutangkis',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
          const SizedBox(height: 4),
          const Text(
            'Tingkatkan teknik footwork, smash, dan hoki bersama pelatih bersertifikasi PBSI.',
            style: TextStyle(fontSize: 11, color: AppColors.textGrey),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.surfaceGrey,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text('Sisa 3 Tiket',
                    style: TextStyle(
                        fontSize: 10, color: AppColors.redAccent,
                        fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 0),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Cari program, kelas, atau instruktur',
          hintStyle:
              const TextStyle(fontSize: 12, color: AppColors.textGrey),
          prefixIcon: const Icon(Icons.search,
              color: AppColors.textGrey, size: 20),
          suffixIcon: const Icon(Icons.tune,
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

  Widget _buildFilterChips() {
    return SizedBox(
      height: 44,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        itemCount: _filters.length,
        itemBuilder: (_, i) {
          final sel = i == _selectedFilter;
          return GestureDetector(
            onTap: () => setState(() => _selectedFilter = i),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: sel ? AppColors.primary : AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color:
                        sel ? AppColors.primary : AppColors.borderGrey),
              ),
              child: Text(_filters[i],
                  style: TextStyle(
                      fontSize: 12,
                      color: sel ? Colors.white : AppColors.textDark,
                      fontWeight:
                          sel ? FontWeight.bold : FontWeight.normal)),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeaturedMasterclass(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.1), blurRadius: 10)
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            Container(
              height: 180,
              color: AppColors.primaryDark,
              child: const Center(
                child: Icon(Icons.sports_tennis,
                    color: Colors.white38, size: 70),
              ),
            ),
            Positioned(
              top: 10,
              left: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.goldAccent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text('MASTERCLASS EKSKLUSIF',
                    style: TextStyle(
                        color: Colors.black87,
                        fontSize: 9,
                        fontWeight: FontWeight.bold)),
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text('Maks 10 Pax',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold)),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.85),
                      Colors.transparent
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                        'Masterclass Smash & Jumping Power bersama\nCoach Hendra (Ex-Pelatinas)',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.calendar_today_outlined,
                            color: Colors.white70, size: 12),
                        const Text(
                            '  Sabtu, 28 Okt 2024  ',
                            style: TextStyle(
                                color: Colors.white70, fontSize: 10)),
                        const Icon(Icons.access_time_outlined,
                            color: Colors.white70, size: 12),
                        const Text('  08:00 – 12:00 WIB',
                            style: TextStyle(
                                color: Colors.white70, fontSize: 10)),
                      ],
                    ),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            color: Colors.white70, size: 12),
                        const Text(
                            '  GOR Cilandak • Court 1 & 2 (Karpet BWF)',
                            style: TextStyle(
                                color: Colors.white70, fontSize: 10)),
                      ],
                    ),
                    Row(
                      children: [
                        Container(
                          margin: const EdgeInsets.only(top: 4, right: 4),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text('Harga Premium',
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 9)),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 4, right: 4),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text('Video Analisis Demo',
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 9)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('HARGA NORMAL',
                                style: TextStyle(
                                    color: Colors.white70, fontSize: 9)),
                            Text('Rp 250.000',
                                style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                        ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content:
                                    Text('Tiket masterclass dipesan!'),
                                backgroundColor: AppColors.primary,
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.accent,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(10)),
                          ),
                          child: const Text('Amankan Tiket ›',
                              style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCoaches(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 4, 14, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Pelatih Terbaik & Bersertifikat',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark)),
              GestureDetector(
                onTap: () {},
                child: const Text('Lihat\nSemua',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                        fontSize: 12,
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 14),
          child: Text(
              'Bimbingan teknik privat bagulung dari instruktur platform',
              style: TextStyle(fontSize: 11, color: AppColors.textGrey)),
        ),
        const SizedBox(height: 10),
        _coachCard(
          context,
          name: 'Coach Hendra Setiawan',
          title: 'Mantan Atlet Nasional',
          rating: '4.9',
          reviews: '(89)',
          specs: 'Double Tactics & Net Play',
          price: 'Rp 175.000',
        ),
        _coachCard(
          context,
          name: 'Coach Siti Rahma',
          title: 'Pelatih Remaja & Fisik',
          rating: '4.8',
          reviews: '(74)',
          specs: 'Footwork Fundamentals &...',
          price: 'Rp 130.000',
        ),
        _coachCard(
          context,
          name: 'Coach Ardianto',
          title: '',
          rating: '5.0',
          reviews: '(32)',
          specs: 'Single Play & Stamina Drill',
          price: 'Rp 200.000',
        ),
      ],
    );
  }

  Widget _coachCard(
    BuildContext context, {
    required String name,
    required String title,
    required String rating,
    required String reviews,
    required String specs,
    required String price,
  }) {
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 0, 14, 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 6)
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: AppColors.primary,
            child: Text(name.substring(6, 8).toUpperCase(),
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(name,
                          style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark)),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star,
                            color: AppColors.goldAccent, size: 12),
                        Text(' $rating $reviews',
                            style: const TextStyle(
                                fontSize: 10,
                                color: AppColors.textGrey)),
                      ],
                    ),
                  ],
                ),
                if (title.isNotEmpty)
                  Text(title,
                      style: const TextStyle(
                          fontSize: 11, color: AppColors.textGrey)),
                Row(
                  children: [
                    const Icon(Icons.check_circle,
                        size: 10, color: AppColors.primary),
                    Expanded(
                      child: Text('  Spesialisasi: $specs',
                          style: const TextStyle(
                              fontSize: 10,
                              color: AppColors.textGrey),
                          overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('TARIF PRIVAT',
                            style: TextStyle(
                                fontSize: 9, color: AppColors.textGrey)),
                        Text(price,
                            style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark)),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Jadwalkan sesi dengan $name'),
                            backgroundColor: AppColors.primary,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        textStyle: const TextStyle(fontSize: 11),
                      ),
                      child: const Text('Jadwalkan Sesi'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulananProgram(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.primaryDark,
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text('TERSTRUKTUR',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Program Akademi Rutin Bulanan',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold)),
          const Text(
              'Kurikulum bertingkat dengan evaluasi performa per kuartal',
              style: TextStyle(color: Colors.white70, fontSize: 11)),
          const SizedBox(height: 14),
          _bulananCard(
            context,
            tag: 'Paling Diminati Dewasa',
            tagColor: AppColors.goldAccent,
            title: 'Paket Intensif Bulanan (8× Pertemuan)',
            subtitle: 'Tiap Selasa & Kamis sore (18.30 – 20.30 WIB)',
            features: [
              'Lapangan karpet Taraflex milik standar BWF',
              'Shuttlecock latihan tidak terbatas (Full Shuttlecock)',
              'Konsultasi racket+string & teres teman profesional',
            ],
            price: 'Rp 850.000',
            unit: '/bulan',
            buttonLabel: 'Daftar Kelas',
          ),
          const SizedBox(height: 10),
          _bulananCard(
            context,
            tag: 'Junior Development',
            tagColor: AppColors.accent,
            title: 'Kelas Anak & Remaja (Pembinaan Atlet Muda)',
            subtitle: 'Usia 7 – 16 Tahun • Weekend/Pagi',
            features: [
              'Fokus pada pengembangan koordinasi motorik, multi-tangan, kelincahan dasar langkah footwork, kedisiplinan, dan sportivitas bertanding.',
            ],
            price: 'Rp 600.000',
            unit: '/bln per anak',
            buttonLabel: 'Daftar Anak',
          ),
        ],
      ),
    );
  }

  Widget _bulananCard(
    BuildContext context, {
    required String tag,
    required Color tagColor,
    required String title,
    required String subtitle,
    required List<String> features,
    required String price,
    required String unit,
    required String buttonLabel,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: tagColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(tag,
                style: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87)),
          ),
          const SizedBox(height: 6),
          Text(title,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.bold)),
          Text(subtitle,
              style: const TextStyle(
                  color: Colors.white70, fontSize: 11)),
          const SizedBox(height: 8),
          ...features.map((f) => Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('✓ ',
                        style: TextStyle(
                            color: AppColors.accent, fontSize: 11)),
                    Expanded(
                      child: Text(f,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 11)),
                    ),
                  ],
                ),
              )),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('BIAYA BULANAN',
                      style: TextStyle(
                          color: Colors.white70, fontSize: 9)),
                  Row(
                    children: [
                      Text(price,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold)),
                      Text(unit,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 10)),
                    ],
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Mendaftar $title'),
                      backgroundColor: AppColors.primary,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  textStyle: const TextStyle(fontSize: 12),
                ),
                child: Text(buttonLabel),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFreeAssessment(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 0, 14, 0),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text('FREE ASSESSMENT',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Cek Tingkat Kemahiranmu',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold)),
          const Text(
            'Ikuti asesmen kamu. Beginner, Intermediate, atau Advance melalui Skill Assessment MySILMA.',
            style: TextStyle(color: Colors.white70, fontSize: 11),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              ...['B', 'I', 'A'].map((l) => Container(
                    margin: const EdgeInsets.only(right: 6),
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(l,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold)),
                    ),
                  )),
              const Expanded(
                child: Text('Ikuti penilaian 3 menit saja!',
                    style: TextStyle(
                        color: Colors.white70, fontSize: 11)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Memulai skill assessment'),
                    backgroundColor: AppColors.primary,
                  ),
                );
              },
              icon: const Icon(Icons.play_circle_outlined, size: 16),
              label: const Text('Mulai Uji Skill Sekarang ›'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.primary,
                padding:
                    const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                textStyle: const TextStyle(
                    fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
