import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TurnamenScreen extends StatefulWidget {
  const TurnamenScreen({super.key});

  @override
  State<TurnamenScreen> createState() => _TurnamenScreenState();
}

class _TurnamenScreenState extends State<TurnamenScreen> {
  int _selectedCategory = 0;
  final _categories = ['Semua Kategori', 'Ganda Dewasa (Open)', 'Tunggal Pe'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(context),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearch(),
            _buildCategoryFilter(),
            _buildFeaturedTournament(context),
            _buildLiveMatchBanner(context),
            _buildTournamentList(context),
            _buildOrganizeBanner(context),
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
            child: const Icon(Icons.sports_tennis,
                color: AppColors.primary, size: 16),
          ),
          const SizedBox(width: 8),
          const Text('Turnamen',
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

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Cari kejuaraan, open tournament, cup...',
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

  Widget _buildCategoryFilter() {
    return SizedBox(
      height: 44,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        itemCount: _categories.length,
        itemBuilder: (_, i) {
          final sel = i == _selectedCategory;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = i),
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
              child: Text(_categories[i],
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

  Widget _buildFeaturedTournament(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            Container(
              height: 200,
              color: AppColors.primaryDark,
              child: const Center(
                child: Icon(Icons.emoji_events,
                    color: Colors.white38, size: 80),
              ),
            ),
            Positioned(
              top: 10,
              left: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.redAccent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.access_time,
                        color: Colors.white, size: 12),
                    SizedBox(width: 4),
                    Text('SISA 4 SLOT TIM',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text('15 – 18 Nov 2024',
                    style: TextStyle(
                        color: Colors.white, fontSize: 10)),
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
                      Colors.black.withOpacity(0.8),
                      Colors.transparent
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('MAJOR SERIES JAKARTA',
                        style: TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                            letterSpacing: 1)),
                    const Text('SILMA Super Series\nJakarta 2024',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            color: Colors.white70, size: 12),
                        const Expanded(
                          child: Text(
                              ' GOR Cilandak & Smash Arena Senayan',
                              style: TextStyle(
                                  color: Colors.white70, fontSize: 11),
                              overflow: TextOverflow.ellipsis),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text('Total Hadiah\nRp 45.000.000',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: AppColors.goldAccent,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.verified_outlined,
                            color: Colors.white70, size: 12),
                        const Text(' Medali & Sertifikat PBSI/DNI',
                            style: TextStyle(
                                color: Colors.white70, fontSize: 10)),
                        const Spacer(),
                        const Icon(Icons.event_seat_outlined,
                            color: Colors.white70, size: 12),
                        const Text(' 29/32 Tim',
                            style: TextStyle(
                                color: Colors.white70, fontSize: 10)),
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

  Widget _buildLiveMatchBanner(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 6)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.redAccent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.circle, color: Colors.white, size: 8),
                    SizedBox(width: 4),
                    Text('LIVE MATCH SEDANG BERJALAN',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _courtLive('Beranda', Icons.home_outlined, false),
              _courtLive('Booking', Icons.calendar_today_outlined, false),
              _courtLive('Mabar', Icons.people_outline, false),
              _courtLive('Turnamen', Icons.emoji_events_outlined, true),
              _courtLive('Jadwal Saya', Icons.event_note_outlined, false),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.visibility_outlined,
                  size: 14, color: AppColors.primary),
              label: const Text('Pantau Live Match & Bracket Lengkap',
                  style: TextStyle(fontSize: 12)),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _courtLive(String label, IconData icon, bool selected) {
    return Column(
      children: [
        Icon(icon,
            color: selected ? AppColors.primary : AppColors.textGrey,
            size: 22),
        const SizedBox(height: 2),
        Text(label,
            style: TextStyle(
                fontSize: 10,
                color: selected ? AppColors.primary : AppColors.textGrey)),
      ],
    );
  }

  Widget _buildTournamentList(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Turnamen Pilihan Terdekat',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark)),
              GestureDetector(
                onTap: () {},
                child: const Text('Menampilkan 2 Turnamen',
                    style: TextStyle(
                        fontSize: 11, color: AppColors.textGrey)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        _tournamentCard(
          context,
          badge: 'OPEN TOURNAMENT NON-PELATNAS',
          name: 'Piala Walikota Cup\nBadminton Open',
          subtitle: 'Ganda Putra Formula s/d Menengah',
          date: '3 – 5 Nov 2024',
          location: 'GOR Bulungan, Jaksel',
          totalPrize: 'Rp 15.000.000',
          participants: '28 / 32 Tim',
          regFee: 'Rp 400.000/tim',
          tag1Label: 'Info Regulasi',
          tag2Label: 'Daftar Tim',
          primaryAction: true,
        ),
        _tournamentCard(
          context,
          badge: '',
          name: 'Badminton\nCommunity League S3',
          subtitle: '3 Partai (MXD, HD2, XD)',
          date: '9 – 10 Nov 2024',
          location: 'Smash Pancoran',
          totalPrize: 'Rp 25.000.000',
          participants: '12 / 16 Klub',
          regFee: 'Rp 750.000/klub',
          tag1Label: 'Aturan Beregu',
          tag2Label: 'Daftar Klub',
          primaryAction: false,
          bottomNote: 'Daftar Klub lagi!',
        ),
      ],
    );
  }

  Widget _tournamentCard(
    BuildContext context, {
    required String badge,
    required String name,
    required String subtitle,
    required String date,
    required String location,
    required String totalPrize,
    required String participants,
    required String regFee,
    required String tag1Label,
    required String tag2Label,
    required bool primaryAction,
    String? bottomNote,
  }) {
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 0, 14, 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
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
                if (badge.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(bottom: 6),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.greenLight,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(badge,
                        style: const TextStyle(
                            fontSize: 9, color: AppColors.primary)),
                  ),
                Text(name,
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark)),
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 11, color: AppColors.textGrey)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined,
                        size: 12, color: AppColors.textGrey),
                    Text('  $date',
                        style: const TextStyle(
                            fontSize: 11, color: AppColors.textGrey)),
                    const SizedBox(width: 10),
                    const Icon(Icons.location_on_outlined,
                        size: 12, color: AppColors.textGrey),
                    Text('  $location',
                        style: const TextStyle(
                            fontSize: 11, color: AppColors.textGrey)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _infoChip('Total Hadiah', totalPrize),
                    _infoChip('Kuota Tim', participants),
                    _infoChip('Biaya Registrasi', regFee),
                  ],
                ),
                if (bottomNote != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text('🏸 $bottomNote',
                          style: const TextStyle(
                              fontSize: 10, color: AppColors.primary)),
                    ),
                  ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 14, vertical: 10),
            decoration: const BoxDecoration(
              border: Border(
                  top: BorderSide(color: AppColors.borderGrey)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.primary,
                      side: const BorderSide(color: AppColors.primary),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: Text(tag1Label,
                        style: const TextStyle(fontSize: 12)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Mendaftar $tag2Label'),
                          backgroundColor: AppColors.primary,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryAction
                          ? AppColors.primary
                          : AppColors.accent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: Text(tag2Label,
                        style: const TextStyle(fontSize: 12)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoChip(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 9, color: AppColors.textGrey)),
        Text(value,
            style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark)),
      ],
    );
  }

  Widget _buildOrganizeBanner(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(14),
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
                child: const Row(
                  children: [
                    Icon(Icons.verified, color: Colors.white, size: 10),
                    SizedBox(width: 4),
                    Text('SILMA TOURNAMENT ORGANIZER',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text('Punya Komunitas atau Pengelola GOR?',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          const Text(
            'Kelola bagan gugur, live score, dan e-sertifikat otomatis di MySILMA.',
            style: TextStyle(color: Colors.white70, fontSize: 11),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Membuka formulir buat turnamen'),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
            icon: const Icon(Icons.add_circle_outline, size: 16),
            label: const Text('Buat Turnamen Sekarang'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(
                  horizontal: 18, vertical: 10),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              textStyle: const TextStyle(
                  fontSize: 13, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
