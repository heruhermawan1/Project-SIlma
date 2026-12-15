import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class MabarScreen extends StatefulWidget {
  const MabarScreen({super.key});

  @override
  State<MabarScreen> createState() => _MabarScreenState();
}

class _MabarScreenState extends State<MabarScreen> {
  int _selectedCategory = 0;
  final _categories = [
    'Open Play',
    'Tantang Tim',
    'Klub Santai',
  ];

  int _selectedLevel = 0;
  final _levels = [
    'Semua Level (14)',
    'Beginner Friendly',
    'Intermediate',
    'Advanced',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCategoryTabs(),
            _buildBannerBuatSesi(context),
            _buildLevelFilter(),
            _buildSesiTerbuka(context),
            _buildTopKomunitas(context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.white,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(10),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.greenLight,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(Icons.sports_tennis,
              color: AppColors.primary, size: 18),
        ),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('MySILMA',
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark)),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.greenBadge,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text('LIVE',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          Row(
            children: const [
              Icon(Icons.location_on_outlined,
                  size: 11, color: AppColors.textGrey),
              Text('Kota Bekasi ▾',
                  style: TextStyle(
                      fontSize: 11, color: AppColors.textGrey)),
            ],
          ),
        ],
      ),
      actions: [
        const Icon(Icons.tune_outlined,
            color: AppColors.textDark, size: 22),
        const SizedBox(width: 8),
        Stack(
          children: [
            IconButton(
              icon: const Icon(Icons.notifications_outlined,
                  color: AppColors.textDark),
              onPressed: () {},
            ),
            Positioned(
              right: 8,
              top: 8,
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                    color: AppColors.redAccent, shape: BoxShape.circle),
              ),
            ),
          ],
        ),
        const Padding(
          padding: EdgeInsets.only(right: 12),
          child: CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.greenLight,
            child:
                Icon(Icons.person, color: AppColors.primary, size: 18),
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(height: 1, color: AppColors.borderGrey),
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: [
            const Row(
              children: [
                Icon(Icons.people_outline,
                    size: 14, color: AppColors.primary),
                SizedBox(width: 4),
              ],
            ),
            ..._categories.asMap().entries.map((e) {
              final sel = e.key == _selectedCategory;
              return GestureDetector(
                onTap: () =>
                    setState(() => _selectedCategory = e.key),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 7),
                  decoration: BoxDecoration(
                    color: sel ? AppColors.primary : AppColors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: sel
                            ? AppColors.primary
                            : AppColors.borderGrey),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        e.key == 0
                            ? Icons.play_circle_outline
                            : e.key == 1
                                ? Icons.sports
                                : Icons.groups_outlined,
                        size: 14,
                        color: sel ? Colors.white : AppColors.textDark,
                      ),
                      const SizedBox(width: 4),
                      Text(e.value,
                          style: TextStyle(
                              fontSize: 12,
                              color: sel
                                  ? Colors.white
                                  : AppColors.textDark,
                              fontWeight: sel
                                  ? FontWeight.bold
                                  : FontWeight.normal)),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildBannerBuatSesi(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Punya Jadwal Lapangan?',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold)),
                SizedBox(height: 4),
                Text(
                  'Buka slot patungan & ajak komunitas\nMySILMA join!',
                  style:
                      TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () => _showBuatSesiDialog(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
            ),
            child: const Text('Buat Sesi',
                style: TextStyle(
                    fontSize: 12, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _showBuatSesiDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Buat Sesi Mabar',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const Text('Fitur ini memungkinkan kamu membuka slot lapangan\nuntuk dicari lawan main.',
                style: TextStyle(fontSize: 13, color: AppColors.textGrey)),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Sesi berhasil dibuat!'),
                        backgroundColor: AppColors.primary),
                  );
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary),
                child: const Text('Lanjut Buat Sesi'),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Batal'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLevelFilter() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        itemCount: _levels.length,
        itemBuilder: (_, i) {
          final sel = i == _selectedLevel;
          return GestureDetector(
            onTap: () => setState(() => _selectedLevel = i),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: sel ? AppColors.primary : AppColors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color:
                        sel ? AppColors.primary : AppColors.borderGrey),
              ),
              child: Text(_levels[i],
                  style: TextStyle(
                      fontSize: 11,
                      color: sel ? Colors.white : AppColors.textDark,
                      fontWeight:
                          sel ? FontWeight.bold : FontWeight.normal)),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSesiTerbuka(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Sesi Terbuka Minggu Ini',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark)),
              Text('Urutkan Waktu ▾',
                  style: TextStyle(
                      fontSize: 11, color: AppColors.textGrey)),
            ],
          ),
        ),
        _mabarCard(
          context,
          avatar: 'RA',
          name: 'Rian Ardianto',
          club: 'PB Cilandak',
          title: 'Mabar Santai...',
          level: 'Beginner - Inter',
          levelColor: AppColors.accent,
          date: 'Kamis, 25 Okt 20:0',
          duration: '2 Jam (Lap. 3)',
          location: 'GOR Silma Bintara Sport Centre, Kota Bekasi',
          participants: ['RI', 'BV', '+3'],
          totalSlots: '6/8 Pemain',
          shuttle: 'Shuttle JP Gold',
          price: 'Rp 35.000',
          unit: '/org',
          buttonLabel: 'Gabung Mabar',
          buttonIcon: Icons.people_alt_outlined,
        ),
        _mabarCard(
          context,
          avatar: 'CH',
          name: 'Coach Hendra',
          club: 'Smash Mania',
          title: 'Sparring Rutin...',
          level: 'Inter+ Level',
          levelColor: AppColors.primary,
          date: 'Jadwal',
          duration: 'Durasi',
          location: 'GOR Silma Bintara Sport Centre, Kota Bekasi',
          participants: ['CH', 'SM'],
          totalSlots: 'Sisa 2 slot (6/8)',
          shuttle: 'Shuttle Royal',
          price: 'Rp 45.000',
          unit: '/org',
          buttonLabel: 'Amankan 2 Slot',
          buttonIcon: Icons.lock_outline,
        ),
        _mabarCard(
          context,
          avatar: 'SR',
          name: 'Siti Rahma',
          club: 'GBK Squad',
          title: 'Fun Badminton',
          level: 'Ladies Only',
          levelColor: Colors.pink,
          date: 'Minggu, 28 Okt 08',
          duration: '2 Jam Pagi Santai',
          location: 'GOR Silma Bintara Sport Centre, Kota Bekasi',
          participants: ['SF', 'MI', 'NI', '+1'],
          totalSlots: '4/8 Pemain',
          shuttle: 'Bonus Minuman Isotonik',
          price: 'Rp 40.000',
          unit: '/org',
          buttonLabel: 'Gabung Mabar',
          buttonIcon: Icons.people_alt_outlined,
        ),
      ],
    );
  }

  Widget _mabarCard(
    BuildContext context, {
    required String avatar,
    required String name,
    required String club,
    required String title,
    required String level,
    required Color levelColor,
    required String date,
    required String duration,
    required String location,
    required List<String> participants,
    required String totalSlots,
    required String shuttle,
    required String price,
    required String unit,
    required String buttonLabel,
    required IconData buttonIcon,
  }) {
    return Container(
      margin: const EdgeInsets.fromLTRB(14, 0, 14, 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 3)),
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
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundColor: AppColors.primary,
                      child: Text(avatar,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(name,
                                  style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textDark)),
                              const SizedBox(width: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.greenLight,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(club,
                                    style: const TextStyle(
                                        fontSize: 9,
                                        color: AppColors.primary)),
                              ),
                            ],
                          ),
                          Text(title,
                              style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textDark)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: levelColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: levelColor.withOpacity(0.3)),
                      ),
                      child: Text(level,
                          style: TextStyle(
                              fontSize: 10,
                              color: levelColor,
                              fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined,
                        size: 12, color: AppColors.textGrey),
                    const SizedBox(width: 4),
                    Text(date,
                        style: const TextStyle(
                            fontSize: 11, color: AppColors.textGrey)),
                    const SizedBox(width: 10),
                    const Icon(Icons.access_time_outlined,
                        size: 12, color: AppColors.textGrey),
                    const SizedBox(width: 4),
                    Text(duration,
                        style: const TextStyle(
                            fontSize: 11, color: AppColors.textGrey)),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined,
                        size: 12, color: AppColors.textGrey),
                    Expanded(
                      child: Text(' $location',
                          style: const TextStyle(
                              fontSize: 11, color: AppColors.textGrey),
                          overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    ...participants.map((p) => Container(
                          margin: const EdgeInsets.only(right: 4),
                          width: 26,
                          height: 26,
                          decoration: BoxDecoration(
                            color: p.startsWith('+')
                                ? AppColors.surfaceGrey
                                : AppColors.primary,
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: AppColors.white, width: 1.5),
                          ),
                          child: Center(
                            child: Text(p,
                                style: TextStyle(
                                    color: p.startsWith('+')
                                        ? AppColors.textGrey
                                        : Colors.white,
                                    fontSize: 9,
                                    fontWeight: FontWeight.bold)),
                          ),
                        )),
                    const SizedBox(width: 6),
                    Text(totalSlots,
                        style: const TextStyle(
                            fontSize: 11, color: AppColors.textGrey)),
                    const Spacer(),
                    const Icon(Icons.sports_tennis,
                        size: 12, color: AppColors.primary),
                    const SizedBox(width: 4),
                    Text(shuttle,
                        style: const TextStyle(
                            fontSize: 11, color: AppColors.primary)),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: AppColors.borderGrey)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Patungan Sesi',
                        style: TextStyle(
                            fontSize: 10, color: AppColors.textGrey)),
                    Row(
                      children: [
                        Text(price,
                            style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark)),
                        Text(unit,
                            style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.textGrey)),
                      ],
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Bergabung ke sesi $title'),
                        backgroundColor: AppColors.primary,
                      ),
                    );
                  },
                  icon: Icon(buttonIcon, size: 14),
                  label: Text(buttonLabel),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 8),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    textStyle: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopKomunitas(BuildContext context) {
    final komunitas = [
      {
        'rank': 1,
        'name': 'PB Garuda Smashers',
        'area': 'Jakarta Barat',
        'members': '248 Member',
        'rate': '89% Win Rate',
        'mabar': '32 Mabar / jam',
      },
      {
        'rank': 2,
        'name': 'Sudirman Shuttlers Club',
        'area': 'Jakarta Pusat',
        'members': '184 Member',
        'rate': '81% Win Rate',
        'mabar': '24 Mabar / jam',
      },
      {
        'rank': 3,
        'name': 'Tebet Night Badminton',
        'area': 'Jakarta Selatan',
        'members': '142 Member',
        'rate': '76% Win Rate',
        'mabar': '18 Mabar / jam',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Text('🏆 ', style: TextStyle(fontSize: 14)),
                  Text('Top Komunitas & Klub Aktif',
                      style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark)),
                ],
              ),
              GestureDetector(
                onTap: () {},
                child: const Text('Lihat Semua',
                    style: TextStyle(
                        fontSize: 12,
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 6)
            ],
          ),
          child: Column(
            children: komunitas.asMap().entries.map((e) {
              final k = e.value;
              final isLast = e.key == komunitas.length - 1;
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    child: Row(
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: e.key == 0
                                ? AppColors.goldAccent
                                : e.key == 1
                                    ? Colors.grey[300]
                                    : const Color(0xFFCD7F32),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text('${k['rank']}',
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                    color: Colors.white)),
                          ),
                        ),
                        const SizedBox(width: 10),
                        const CircleAvatar(
                          radius: 18,
                          backgroundColor: AppColors.greenLight,
                          child: Icon(Icons.people,
                              color: AppColors.primary, size: 18),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(k['name'] as String,
                                  style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textDark)),
                              Row(
                                children: [
                                  Text(k['members'] as String,
                                      style: const TextStyle(
                                          fontSize: 11,
                                          color: AppColors.textGrey)),
                                  const Text(' • ',
                                      style: TextStyle(
                                          color: AppColors.textGrey)),
                                  Text(k['area'] as String,
                                      style: const TextStyle(
                                          fontSize: 11,
                                          color: AppColors.textGrey)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(k['rate'] as String,
                                style: const TextStyle(
                                    fontSize: 11,
                                    color: AppColors.greenBadge,
                                    fontWeight: FontWeight.bold)),
                            Text(k['mabar'] as String,
                                style: const TextStyle(
                                    fontSize: 10,
                                    color: AppColors.textGrey)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (!isLast)
                    const Divider(height: 1, indent: 14, endIndent: 14),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
