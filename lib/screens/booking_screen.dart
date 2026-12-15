import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'pembayaran.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  int _selectedDay = 0;
  int _selectedCourt = 0;
  int _racketCount = 0;
  bool _kokSelected = false;
  bool _wasitSelected = false;
  String? _selectedSlot;

  final List<Map<String, dynamic>> _days = [
    {'day': 'RAB', 'date': '24', 'month': 'Okt'},
    {'day': 'KAM', 'date': '25', 'month': 'Okt'},
    {'day': 'JUM', 'date': '26', 'month': 'Okt'},
    {'day': 'SAB', 'date': '27', 'month': 'Okt'},
    {'day': 'MIN', 'date': '28', 'month': 'Okt'},
    {'day': 'SEN', 'date': '29', 'month': 'Okt'},
    {'day': 'SEL', 'date': '30', 'month': 'Okt'},
  ];

  final List<String> _courts = [
    'Semua Lapangan',
    'Lapangan 1 (Vinyl)',
    'Lapangan 2 (Vinyl)',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: AppColors.greenLight,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(
                Icons.sports_tennis,
                color: AppColors.primary,
                size: 16,
              ),
            ),
            const SizedBox(width: 6),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MySILMA',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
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
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // GOR Info Header
            Container(
              color: AppColors.white,
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          width: 60,
                          height: 60,
                          color: AppColors.primary,
                          child: const Icon(
                            Icons.sports_tennis,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                _buildBadge(
                                  '★ Taraflex Vinyl',
                                  AppColors.primary,
                                ),
                                const SizedBox(width: 6),
                                _buildBadge(
                                  '4.9 (1.2k)',
                                  AppColors.goldAccent,
                                  textColor: Colors.black87,
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'GOR Silma Hall A Sport Center',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark,
                              ),
                            ),
                            const Text(
                              'Jl. TB Simatupang No. 18, Cilandak, Jaksel',
                              style: TextStyle(
                                fontSize: 11,
                                color: AppColors.textGrey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    '4 Court Standar BWF • AC & Shower',
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      color: AppColors.textGrey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Date Picker
            Container(
              color: AppColors.white,
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Pilih Tanggal Main',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark,
                        ),
                      ),
                      const Text(
                        'Oktober 2024',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.textGrey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(_days.length, (i) {
                      final d = _days[i];
                      final sel = i == _selectedDay;

                      return GestureDetector(
                        onTap: () => setState(() => _selectedDay = i),
                        child: Container(
                          width: 54,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: sel
                                ? AppColors.primary
                                : AppColors.surfaceGrey,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: sel
                                  ? AppColors.primary
                                  : AppColors.borderGrey,
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                d['day'] as String,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: sel
                                      ? Colors.white70
                                      : AppColors.textGrey,
                                ),
                              ),
                              Text(
                                d['date'] as String,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: sel
                                      ? Colors.white
                                      : AppColors.textDark,
                                ),
                              ),
                              Text(
                                d['month'] as String,
                                style: TextStyle(
                                  fontSize: 10,
                                  color: sel
                                      ? Colors.white70
                                      : AppColors.textGrey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Court Filter
            Container(
              color: AppColors.white,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.grid_view_outlined,
                      size: 16,
                      color: AppColors.textGrey,
                    ),
                    const SizedBox(width: 8),
                    ...List.generate(_courts.length, (i) {
                      final sel = i == _selectedCourt;

                      return GestureDetector(
                        onTap: () => setState(() => _selectedCourt = i),
                        child: Container(
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: sel
                                ? AppColors.primary
                                : AppColors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: sel
                                  ? AppColors.primary
                                  : AppColors.borderGrey,
                            ),
                          ),
                          child: Text(
                            _courts[i],
                            style: TextStyle(
                              fontSize: 12,
                              color: sel
                                  ? Colors.white
                                  : AppColors.textDark,
                              fontWeight: sel
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Slot Legend
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),
              child: Row(
                children: [
                  _legendItem(
                    AppColors.greenLight,
                    AppColors.primary,
                    '● Tersedia',
                  ),
                  const SizedBox(width: 12),
                  _legendItem(
                    AppColors.primary.withOpacity(0.1),
                    AppColors.primary,
                    '● Dipilih (2)',
                  ),
                  const SizedBox(width: 12),
                  _legendItem(
                    AppColors.borderGrey,
                    AppColors.textGrey,
                    'Tarif',
                  ),
                  const SizedBox(width: 12),
                  _legendItem(
                    AppColors.orangeAccent.withOpacity(0.1),
                    AppColors.orangeAccent,
                    '● Promo',
                  ),
                ],
              ),
            ),

            // Slots
            _buildSlotSection(context),

            const SizedBox(height: 8),

            // Add-ons
            _buildAddOns(),

            const SizedBox(height: 80),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(context),
    );
  }

  Widget _legendItem(Color bg, Color textColor, String label) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(fontSize: 10, color: textColor),
        ),
      ],
    );
  }

  Widget _buildBadge(
    String text,
    Color color, {
    Color textColor = Colors.white,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSlotSection(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _slotGroup('Slot Pagi (07:00 – 12:00)', 'Hemat s/d 25%', [
            _slotItem('07:00–08:00', 'Rp 50.000', 'promo', false),
            _slotItem('08:00–09:00', null, 'private', false),
            _slotItem('09:00–10:00', 'Rp 50.000', 'available', false),
            _slotItem('10:00–11:00', null, 'lock', false),
          ]),
          const SizedBox(height: 14),
          _slotGroup('Slot Siang (13:00 – 17:00)', 'Standard Rate', [
            _slotItem('14:00–15:00', 'Rp 65.000', 'available', false),
            _slotItem('15:00–16:00', 'Rp 65.000', 'available', false),
            _slotItem('16:00–17:00', null, 'booked_club', false),
          ]),
          const SizedBox(height: 14),
          _slotGroup('Slot Prime Malam (18:00 – 23:00)', 'Paling Favorit', [
            _slotItem('18:00–19:00', null, 'booked', false),
            _slotItem('19:00–20:00', 'Rp 75.000', 'selected', false),
            _slotItem('20:00–21:00', 'Rp 75.000', 'selected', true),
            _slotItem('21:00–22:00', null, 'available', false),
            _slotItem('22:00–23:00', 'Rp 70.000', 'available', false),
          ]),
        ],
      ),
    );
  }

  Widget _slotGroup(String title, String badge, List<Widget> slots) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              title.contains('Pagi')
                  ? Icons.wb_sunny_outlined
                  : title.contains('Siang')
                      ? Icons.wb_sunny
                      : Icons.nights_stay_outlined,
              size: 14,
              color: title.contains('Malam')
                  ? AppColors.primary
                  : AppColors.goldAccent,
            ),
            const SizedBox(width: 6),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 6,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: title.contains('Pagi')
                    ? AppColors.greenLight
                    : title.contains('Malam')
                        ? AppColors.primary
                        : AppColors.surfaceGrey,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                badge,
                style: TextStyle(
                  fontSize: 9,
                  color: title.contains('Malam')
                      ? Colors.white
                      : AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 2.6,
          children: slots,
        ),
      ],
    );
  }

  Widget _slotItem(
    String time,
    String? price,
    String status,
    bool hasLabel,
  ) {
    Color bg;
    Color border;
    Color textColor;
    String? statusText;
    bool selectable = false;

    switch (status) {
      case 'selected':
        bg = AppColors.primary;
        border = AppColors.primary;
        textColor = Colors.white;
        selectable = true;
        break;
      case 'promo':
        bg = AppColors.greenLight;
        border = AppColors.primary;
        textColor = AppColors.primary;
        statusText = 'Promo Pagi';
        selectable = true;
        break;
      case 'available':
        bg = AppColors.surfaceGrey;
        border = AppColors.borderGrey;
        textColor = AppColors.textDark;
        selectable = true;
        break;
      case 'private':
        bg = const Color(0xFFF3F3F3);
        border = AppColors.borderGrey;
        textColor = AppColors.textGrey;
        statusText = 'Sudah Dipesan • Private';
        break;
      case 'lock':
        bg = const Color(0xFFF3F3F3);
        border = AppColors.borderGrey;
        textColor = AppColors.textGrey;
        statusText = 'Dipesan Klub';
        break;
      case 'booked':
        bg = const Color(0xFFF3F3F3);
        border = AppColors.borderGrey;
        textColor = AppColors.textGrey;
        statusText = 'Sudah Dipesan';
        break;
      case 'booked_club':
        bg = const Color(0xFFF3F3F3);
        border = AppColors.borderGrey;
        textColor = AppColors.textGrey;
        statusText = 'Dipesan Pelatih Junior';
        break;
      default:
        bg = AppColors.surfaceGrey;
        border = AppColors.borderGrey;
        textColor = AppColors.textDark;
    }

    return GestureDetector(
      onTap: selectable
          ? () => setState(() => _selectedSlot = time)
          : null,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: _selectedSlot == time
              ? AppColors.primary
              : bg,
          border: Border.all(
            color: _selectedSlot == time
                ? AppColors.primary
                : border,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              time,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: _selectedSlot == time
                    ? Colors.white
                    : textColor,
              ),
            ),
            if (statusText != null)
              Text(
                statusText,
                style: TextStyle(
                  fontSize: 9,
                  color: _selectedSlot == time
                      ? Colors.white70
                      : AppColors.textGrey,
                ),
                overflow: TextOverflow.ellipsis,
              )
            else if (price != null)
              Text(
                price,
                style: TextStyle(
                  fontSize: 10,
                  color: _selectedSlot == time
                      ? Colors.white70
                      : AppColors.textGrey,
                ),
              ),
            if (status == 'selected' || _selectedSlot == time)
              const Text(
                'SLOT1',
                style: TextStyle(
                  fontSize: 8,
                  color: Colors.white70,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddOns() {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.shopping_bag_outlined,
                size: 16,
                color: AppColors.primary,
              ),
              SizedBox(width: 6),
              Text(
                'Peralatan & Add-on Tambahan',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              Spacer(),
              Text(
                'Opsional',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.textGrey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _addOnRow(
            icon: Icons.sports_tennis,
            label: 'Sewa Raket Yonex Nanoray',
            price: '+Rp 15.000 / raket',
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => setState(
                    () => _racketCount =
                        (_racketCount - 1).clamp(0, 5),
                  ),
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.borderGrey,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(Icons.remove, size: 14),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    '$_racketCount',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => setState(
                    () => _racketCount =
                        (_racketCount + 1).clamp(0, 5),
                  ),
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.primary,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Icon(
                      Icons.add,
                      size: 14,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 20),
          _addOnRow(
            icon: Icons.circle_outlined,
            label: '1 Slop Kok Samurai Hitam',
            price: '+Rp 95.000 / slop segel',
            badge: '12 Pcs',
            child: GestureDetector(
              onTap: () => setState(
                () => _kokSelected = !_kokSelected,
              ),
              child: Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: _kokSelected
                      ? AppColors.primary
                      : Colors.transparent,
                  border: Border.all(
                    color: _kokSelected
                        ? AppColors.primary
                        : AppColors.borderGrey,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: _kokSelected
                    ? const Icon(
                        Icons.check,
                        size: 14,
                        color: Colors.white,
                      )
                    : null,
              ),
            ),
          ),
          const Divider(height: 20),
          _addOnRow(
            icon: Icons.person_pin_outlined,
            label: 'Wasit / Umpire Pertandingan',
            price: '+Rp 50.000 / sesi mabar',
            child: Switch(
              value: _wasitSelected,
              onChanged: (v) => setState(
                () => _wasitSelected = v,
              ),
              activeColor: AppColors.primary,
              materialTapTargetSize:
                  MaterialTapTargetSize.shrinkWrap,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Slot terjamin instan. Bebas reschedule hingga 4 jam sebelum jadwal bermain tanpa penalti.',
            style: TextStyle(
              fontSize: 11,
              color: AppColors.textGrey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _addOnRow({
    required IconData icon,
    required String label,
    required String price,
    String? badge,
    required Widget child,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      label,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                  if (badge != null) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        badge,
                        style: const TextStyle(
                          fontSize: 9,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              Text(
                price,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textGrey,
                ),
              ),
            ],
          ),
        ),
        child,
      ],
    );
  }

  // Tombol menuju halaman pembayaran
  Widget _buildBottomBar(BuildContext context) {
    int totalPrice =
        275000 +
        (_racketCount * 15000) +
        (_kokSelected ? 95000 : 0) +
        (_wasitSelected ? 50000 : 0);

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '2 Jam • ${_courts[_selectedCourt]}',
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textGrey,
                  ),
                ),
                Text(
                  'Rp ${_formatPrice(totalPrice)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const Text(
                  'Termasuk Sewa Alat & Shuttlecock',
                  style: TextStyle(
                    fontSize: 10,
                    color: AppColors.textGrey,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: _selectedSlot == null
                ? null
                : () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PembayaranScreen(
                          courtName: _courts[_selectedCourt],
                          date:
                              '${_days[_selectedDay]['date']} ${_days[_selectedDay]['month']} 2024',
                          time: _selectedSlot!,
                          duration: 2,
                          courtPrice: 275000,
                          racketCount: _racketCount,
                          kokSelected: _kokSelected,
                          wasitSelected: _wasitSelected,
                        ),
                      ),
                    );
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              disabledBackgroundColor: Colors.grey.shade400,
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 14,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Row(
              children: [
                Text(
                  'Lanjut Bayar',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 4),
                Icon(Icons.arrow_forward, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatPrice(int price) {
    final s = price.toString();
    final buf = StringBuffer();

    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) {
        buf.write('.');
      }
      buf.write(s[i]);
    }

    return buf.toString();
  }
}