import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class KelolaSlotScreen extends StatefulWidget {
  const KelolaSlotScreen({super.key});

  @override
  State<KelolaSlotScreen> createState() => _KelolaSlotScreenState();
}

class _KelolaSlotScreenState extends State<KelolaSlotScreen> {
  int _selectedDay = 0;
  int _selectedCourt = 0;
  bool _dinamicMode = true;

  final _days = [
    {'day': 'RAB', 'date': '24', 'month': 'Okt'},
    {'day': 'KAM', 'date': '25', 'month': 'Okt'},
    {'day': 'JUM', 'date': '26', 'month': 'Okt'},
    {'day': 'SAB', 'date': '27', 'month': 'Okt'},
    {'day': 'MIN', 'date': '28', 'month': 'Okt'},
    {'day': 'SEN', 'date': '29', 'month': 'Okt'},
    {'day': 'SEL', 'date': '30', 'month': 'Okt'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOccupancy(),
            _buildDayPicker(),
            _buildCourtSelector(),
            _buildSlotManagement(context),
            _buildCourtCondition(),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildOccupancy() {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('JADWAL OPERASIONAL\nAKTIF',
                  style: TextStyle(
                      fontSize: 10,
                      color: AppColors.textGrey,
                      fontWeight: FontWeight.w600)),
              Row(
                children: [
                  const Text('Mode Dinamis ',
                      style: TextStyle(
                          fontSize: 11, color: AppColors.textGrey)),
                  Switch(
                    value: _dinamicMode,
                    onChanged: (v) =>
                        setState(() => _dinamicMode = v),
                    activeColor: AppColors.primary,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Okupansi Hari Ini',
                        style: TextStyle(
                            fontSize: 12, color: AppColors.textGrey)),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: const [
                        Text('87.5%',
                            style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textDark)),
                        SizedBox(width: 6),
                        Text('+12% vs kemarin',
                            style: TextStyle(
                                fontSize: 11,
                                color: AppColors.greenBadge)),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  _quickAction('Kunci', Icons.lock_outline,
                      AppColors.orangeAccent),
                  const SizedBox(height: 6),
                  _quickAction('Cepat', Icons.flash_on_outlined,
                      AppColors.primary),
                  const SizedBox(height: 6),
                  _quickAction('Tarif', Icons.attach_money_outlined,
                      AppColors.greenBadge),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: 0.875,
              backgroundColor: AppColors.borderGrey,
              valueColor: const AlwaysStoppedAnimation(AppColors.primary),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('★ Faktor 28',
                  style: TextStyle(
                      fontSize: 10, color: AppColors.textGrey)),
              Text('● Tersedia 28',
                  style: TextStyle(
                      fontSize: 10, color: AppColors.primary)),
              Text('● Terisi 4',
                  style: TextStyle(
                      fontSize: 10, color: AppColors.textGrey)),
              Text('▲ Terkunci 0',
                  style: TextStyle(
                      fontSize: 10, color: AppColors.textGrey)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _quickAction(String label, IconData icon, Color color) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 4),
            Text(label,
                style: TextStyle(
                    fontSize: 11,
                    color: color,
                    fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Widget _buildDayPicker() {
    return Container(
      color: AppColors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('PILIH TANGGAL SESI',
                  style: TextStyle(
                      fontSize: 10,
                      color: AppColors.textGrey,
                      fontWeight: FontWeight.w600)),
              Text('Bulan Oktober▾',
                  style: TextStyle(
                      fontSize: 11, color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 72,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _days.length,
              itemBuilder: (_, i) {
                final d = _days[i];
                final sel = i == _selectedDay;
                return GestureDetector(
                  onTap: () => setState(() => _selectedDay = i),
                  child: Container(
                    width: 54,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: sel ? AppColors.primary : AppColors.surfaceGrey,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                          color: sel
                              ? AppColors.primary
                              : AppColors.borderGrey),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(d['day'] as String,
                            style: TextStyle(
                                fontSize: 10,
                                color: sel ? Colors.white70 : AppColors.textGrey)),
                        Text(d['date'] as String,
                            style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: sel ? Colors.white : AppColors.textDark)),
                        Text(d['month'] as String,
                            style: TextStyle(
                                fontSize: 9,
                                color: sel ? Colors.white70 : AppColors.textGrey)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              _pill('Se-Rabu 30', true),
              const SizedBox(width: 6),
              _pill('Varian 28', false),
              const SizedBox(width: 6),
              _pill('Tersedia 4', false),
              const SizedBox(width: 6),
              _pill('Terkunci 0', false),
            ],
          ),
        ],
      ),
    );
  }

  Widget _pill(String label, bool selected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : AppColors.surfaceGrey,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(label,
          style: TextStyle(
              fontSize: 10,
              color: selected ? Colors.white : AppColors.textGrey)),
    );
  }

  Widget _buildCourtSelector() {
    final courts = [
      'Lapangan 1',
      'Lapangan 2',
      'Lapangan 3',
      'Lapangan 4',
    ];
    final tags = ['TeraFlex Vinyl Pro', 'TeraFlex Vinyl Pro', 'Tali Ring', 'XIO'];
    return Container(
      color: AppColors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('LAPANGAN DIPILIH',
              style: TextStyle(
                  fontSize: 10,
                  color: AppColors.textGrey,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 2.8,
            ),
            itemCount: courts.length,
            itemBuilder: (_, i) {
              final sel = i == _selectedCourt;
              return GestureDetector(
                onTap: () => setState(() => _selectedCourt = i),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: sel ? AppColors.greenLight : AppColors.surfaceGrey,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: sel ? AppColors.primary : AppColors.borderGrey,
                        width: sel ? 2 : 1),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(courts[i],
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: sel
                                        ? AppColors.primary
                                        : AppColors.textDark)),
                            Text(tags[i],
                                style: const TextStyle(
                                    fontSize: 9,
                                    color: AppColors.textGrey),
                                overflow: TextOverflow.ellipsis),
                          ],
                        ),
                      ),
                      if (i == 1)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 4, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text('BWF',
                              style: TextStyle(
                                  fontSize: 8, color: Colors.white)),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add, size: 14, color: AppColors.primary),
            label: const Text('+ Tambah Blok Khusus',
                style: TextStyle(fontSize: 12)),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: const BorderSide(color: AppColors.primary),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSlotManagement(BuildContext context) {
    return Container(
      color: AppColors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.greenLight,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.calendar_today,
                        size: 12, color: AppColors.primary),
                    SizedBox(width: 4),
                    Text('Sesi Lapangan1 (Rabu, 24 Okt)',
                        style: TextStyle(
                            fontSize: 11,
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              const Spacer(),
              const Icon(Icons.sync_outlined,
                  size: 16, color: AppColors.textGrey),
            ],
          ),
          const SizedBox(height: 2),
          const Text('Buka 07:00–23:00 WIB • Rp Pemesanan d/d 300 an',
              style: TextStyle(fontSize: 10, color: AppColors.textGrey)),
          const SizedBox(height: 14),
          const Text('SESI PAGI (07:00 – 13:00)',
              style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textGrey)),
          const SizedBox(height: 8),
          _slotRow(context, '07:00\n1 jam', 'Lunas Transfer', 'booked',
              'Rp 50.000', 'Detail', null),
          _slotRow(
            context,
            '08:00\n1 jam',
            'TERSEDIA – Slot Kosong Siap!',
            'available',
            'Rp 50.000',
            'Booking',
            'Tarif 50k',
          ),
          _slotRow(context, '09:00\n1 jam', 'Yesenia Online', 'booking',
              'Rp 50.000', 'Konfirmasi Booking', null),
          const SizedBox(height: 10),
          const Text('SESI SIANG (13:00 – 17:00)',
              style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textGrey)),
          const SizedBox(height: 8),
          _slotRow(context, '13:00\n1 jam', 'Rp 65.000', 'available_slot',
              'Rp 65.000', 'Booking', null),
          _slotRow(context, '14:00\n1 jam', 'Sporting Atlet Klub',
              'club', 'Rp 120.000', 'Kontak Tim', null),
          _slotRow(context, '15:00\n1 jam', 'Interval Internal Stator',
              'internal', 'Rp -', 'Kontak Tim', null),
          const SizedBox(height: 10),
          const Text('PRIME TIME MALAM (18:00 – 21:00)',
              style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textGrey)),
          const SizedBox(height: 8),
          _slotRow(context, '18:00\n1 jam', 'Fajar Praeyco', 'booking',
              'Rp 85.000', 'Validasi', 'High Demand'),
          _slotRow(context, '19:00\n1 jam', 'Komunitas Mabar', 'booked',
              'Rp 120.000', 'Cetak Pesanan', null),
          _slotRow(context, '20:00\n2 jam', 'Bp. Rahmat Suni', 'booked',
              'Rp 85.000', 'Tanda Kasih', null),
          _slotRow(context, '21:00\n1 jam', 'Fajar Auto Promo ~25%',
              'promo', 'Rp 70.000', 'Promo Detail', null),
          _slotRow(context, '22:00\n1 jam', 'Atlet Atlet Malam',
              'booking', 'Rp 85.000', 'Tanda Kasih', null),
        ],
      ),
    );
  }

  Widget _slotRow(BuildContext context, String time, String customer,
      String status, String price, String action, String? badge) {
    Color statusColor;
    Color bgColor;
    IconData statusIcon;

    switch (status) {
      case 'booked':
        statusColor = AppColors.greenBadge;
        bgColor = AppColors.greenLight;
        statusIcon = Icons.check_circle_outline;
        break;
      case 'available':
      case 'available_slot':
        statusColor = AppColors.primary;
        bgColor = AppColors.greenLight.withOpacity(0.5);
        statusIcon = Icons.radio_button_unchecked;
        break;
      case 'booking':
        statusColor = AppColors.orangeAccent;
        bgColor = AppColors.orangeAccent.withOpacity(0.08);
        statusIcon = Icons.pending_outlined;
        break;
      case 'club':
        statusColor = AppColors.primary;
        bgColor = AppColors.greenLight;
        statusIcon = Icons.groups_outlined;
        break;
      case 'promo':
        statusColor = AppColors.accent;
        bgColor = AppColors.accent.withOpacity(0.1);
        statusIcon = Icons.local_offer_outlined;
        break;
      default:
        statusColor = AppColors.textGrey;
        bgColor = AppColors.surfaceGrey;
        statusIcon = Icons.info_outline;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: statusColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 42,
            child: Text(time,
                style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Row(
              children: [
                Icon(statusIcon, size: 12, color: statusColor),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(customer,
                      style: const TextStyle(
                          fontSize: 11, color: AppColors.textDark),
                      overflow: TextOverflow.ellipsis),
                ),
                if (badge != null)
                  Container(
                    margin: const EdgeInsets.only(left: 4),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 5, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.redAccent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(badge,
                        style: const TextStyle(
                            fontSize: 8,
                            color: Colors.white,
                            fontWeight: FontWeight.bold)),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$action – $customer'),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(action,
                  style: const TextStyle(
                      fontSize: 10,
                      color: Colors.white,
                      fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourtCondition() {
    return Container(
      color: AppColors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('KONDISI LAPANGAN TERKINI',
                  style: TextStyle(
                      fontSize: 10,
                      color: AppColors.textGrey,
                      fontWeight: FontWeight.w600)),
              Text('CCTV Live',
                  style: TextStyle(
                      fontSize: 10, color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.primaryDark,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.videocam_outlined,
                            color: Colors.white38, size: 24),
                        Text('Lap 1\nSiap Pakai',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.white70, fontSize: 9)),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Container(
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.primaryDark,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.videocam_outlined,
                            color: Colors.white38, size: 24),
                        Text('Lap 2\nBerlangsung',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.white70, fontSize: 9)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.greenLight,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('Tarif Dinamis Akhir Pekan',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark)),
                Text(
                    'AC/colant ke standar terisi lapangan, Tarif & Skema sesuai',
                    style: TextStyle(
                        fontSize: 10, color: AppColors.textGrey)),
                SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Slot Weekday Regular',
                              style: TextStyle(
                                  fontSize: 9, color: AppColors.textGrey)),
                          Text('Rp 90.000 / 115 jam',
                              style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textDark)),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Slot Weekend / Hari Libur',
                              style: TextStyle(
                                  fontSize: 9, color: AppColors.textGrey)),
                          Text('Rp 115.000 / jam',
                              style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textDark)),
                        ],
                      ),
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
}
