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
  bool _dynamicMode = true;

  final List<Map<String, String>> _days = [
    {'day': 'SEN', 'date': '15', 'month': 'Des'},
    {'day': 'SEL', 'date': '16', 'month': 'Des'},
    {'day': 'RAB', 'date': '17', 'month': 'Des'},
    {'day': 'KAM', 'date': '18', 'month': 'Des'},
    {'day': 'JUM', 'date': '19', 'month': 'Des'},
    {'day': 'SAB', 'date': '20', 'month': 'Des'},
    {'day': 'MIN', 'date': '21', 'month': 'Des'},
  ];

  final List<String> _courts = [
    'Lapangan 1',
    'Lapangan 2',
    'Lapangan 3',
    'Lapangan 4',
  ];

  final List<String> _surfaces = [
    'Vinyl',
    'Parquet',
    'Vinyl',
    'Parquet',
  ];

  final List<Map<String, dynamic>> _slots = [
    {'time': '07:00', 'duration': 1, 'customer': 'Booking Hendra', 'status': 'booked', 'price': 50000},
    {'time': '08:00', 'duration': 1, 'customer': 'Slot tersedia', 'status': 'available', 'price': 50000},
    {'time': '09:00', 'duration': 1, 'customer': 'Menunggu konfirmasi', 'status': 'booking', 'price': 50000},
    {'time': '10:00', 'duration': 1, 'customer': 'Slot tersedia', 'status': 'available', 'price': 50000},
    {'time': '11:00', 'duration': 1, 'customer': 'Slot tersedia', 'status': 'available', 'price': 50000},
    {'time': '13:00', 'duration': 1, 'customer': 'Slot tersedia', 'status': 'available', 'price': 65000},
    {'time': '14:00', 'duration': 1, 'customer': 'Komunitas PB', 'status': 'booked', 'price': 65000},
    {'time': '15:00', 'duration': 1, 'customer': 'Slot tersedia', 'status': 'available', 'price': 65000},
    {'time': '16:00', 'duration': 1, 'customer': 'Slot tersedia', 'status': 'available', 'price': 65000},
    {'time': '18:00', 'duration': 1, 'customer': 'Fajar Praeyco', 'status': 'booked', 'price': 85000},
    {'time': '19:00', 'duration': 1, 'customer': 'Slot tersedia', 'status': 'available', 'price': 85000},
    {'time': '20:00', 'duration': 2, 'customer': 'Slot tersedia', 'status': 'available', 'price': 85000},
    {'time': '22:00', 'duration': 1, 'customer': 'Perawatan lapangan', 'status': 'locked', 'price': 85000},
  ];

  int get _availableCount =>
      _slots.where((s) => s['status'] == 'available').length;

  int get _bookedCount =>
      _slots.where((s) => s['status'] == 'booked').length;

  int get _lockedCount =>
      _slots.where((s) => s['status'] == 'locked').length;

  int get _occupancy {
    if (_slots.isEmpty) return 0;
    return ((_bookedCount / _slots.length) * 100).round();
  }

  String get _selectedDate {
    final d = _days[_selectedDay];
    return '${d['day']}, ${d['date']} ${d['month']}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildOccupancy(),
            _buildDayPicker(),
            _buildCourtSelector(),
            _buildSlotManagement(),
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
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'JADWAL OPERASIONAL AKTIF',
                style: TextStyle(
                  fontSize: 10,
                  color: AppColors.textGrey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  const Text(
                    'Mode Dinamis',
                    style: TextStyle(fontSize: 11, color: AppColors.textGrey),
                  ),
                  Switch(
                    value: _dynamicMode,
                    onChanged: (value) {
                      setState(() => _dynamicMode = value);
                      _showMessage(
                        value
                            ? 'Mode Dinamis diaktifkan'
                            : 'Mode Dinamis dinonaktifkan',
                      );
                    },
                    activeColor: AppColors.primary,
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
                    const Text(
                      'Okupansi Jadwal',
                      style: TextStyle(fontSize: 12, color: AppColors.textGrey),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$_occupancy%',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textDark,
                      ),
                    ),
                    const Text(
                      'Berdasarkan status slot contoh',
                      style: TextStyle(fontSize: 10, color: AppColors.textGrey),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _quickAction('Kunci Slot', Icons.lock_outline,
                      AppColors.orangeAccent, _lockAvailableSlots),
                  const SizedBox(height: 6),
                  _quickAction('Buka Slot', Icons.lock_open,
                      AppColors.primary, _unlockSlots),
                  const SizedBox(height: 6),
                  _quickAction('Atur Tarif', Icons.attach_money,
                      AppColors.greenBadge, _showTariffDialog),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: _slots.isEmpty ? 0 : _bookedCount / _slots.length,
              backgroundColor: AppColors.borderGrey,
              valueColor: const AlwaysStoppedAnimation(AppColors.primary),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 12,
            runSpacing: 6,
            children: [
              _legend('Tersedia $_availableCount', AppColors.primary),
              _legend('Terisi $_bookedCount', AppColors.greenBadge),
              _legend('Terkunci $_lockedCount', AppColors.orangeAccent),
            ],
          ),
        ],
      ),
    );
  }

  Widget _quickAction(
    String label,
    IconData icon,
    Color color,
    VoidCallback action,
  ) {
    return InkWell(
      onTap: action,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 5),
            Text(
              label,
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

  Widget _legend(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.circle, size: 8, color: color),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 10, color: AppColors.textGrey)),
      ],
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
          const Text(
            'PILIH TANGGAL SESI',
            style: TextStyle(
              fontSize: 10,
              color: AppColors.textGrey,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 72,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _days.length,
              itemBuilder: (context, index) {
                final day = _days[index];
                final selected = index == _selectedDay;

                return GestureDetector(
                  onTap: () => setState(() => _selectedDay = index),
                  child: Container(
                    width: 54,
                    margin: const EdgeInsets.only(right: 8),
                    decoration: BoxDecoration(
                      color: selected ? AppColors.primary : AppColors.surfaceGrey,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: selected ? AppColors.primary : AppColors.borderGrey,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          day['day']!,
                          style: TextStyle(
                            fontSize: 10,
                            color: selected ? Colors.white70 : AppColors.textGrey,
                          ),
                        ),
                        Text(
                          day['date']!,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: selected ? Colors.white : AppColors.textDark,
                          ),
                        ),
                        Text(
                          day['month']!,
                          style: TextStyle(
                            fontSize: 9,
                            color: selected ? Colors.white70 : AppColors.textGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Jadwal tanggal $_selectedDate',
            style: const TextStyle(fontSize: 11, color: AppColors.primary),
          ),
        ],
      ),
    );
  }

  Widget _buildCourtSelector() {
    return Container(
      color: AppColors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'PILIH LAPANGAN',
            style: TextStyle(
              fontSize: 10,
              color: AppColors.textGrey,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _courts.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 2.8,
            ),
            itemBuilder: (context, index) {
              final selected = index == _selectedCourt;

              return GestureDetector(
                onTap: () => setState(() => _selectedCourt = index),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.greenLight : AppColors.surfaceGrey,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: selected ? AppColors.primary : AppColors.borderGrey,
                      width: selected ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _courts[index],
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: selected ? AppColors.primary : AppColors.textDark,
                              ),
                            ),
                            Text(
                              _surfaces[index],
                              style: const TextStyle(
                                fontSize: 10,
                                color: AppColors.textGrey,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (selected)
                        const Icon(Icons.check_circle, size: 16, color: AppColors.primary),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: _showAddBlockDialog,
            icon: const Icon(Icons.add, size: 16),
            label: const Text('Tambah Blok Khusus'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: const BorderSide(color: AppColors.primary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSlotManagement() {
    final morning = _slots.where((s) {
      final hour = int.parse((s['time'] as String).split(':')[0]);
      return hour >= 7 && hour < 13;
    }).toList();

    final afternoon = _slots.where((s) {
      final hour = int.parse((s['time'] as String).split(':')[0]);
      return hour >= 13 && hour < 18;
    }).toList();

    final evening = _slots.where((s) {
      final hour = int.parse((s['time'] as String).split(':')[0]);
      return hour >= 18;
    }).toList();

    return Container(
      color: AppColors.white,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${_courts[_selectedCourt]} • $_selectedDate',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Permukaan ${_surfaces[_selectedCourt]} • Jadwal operasional 07:00–23:00',
            style: const TextStyle(fontSize: 10, color: AppColors.textGrey),
          ),
          const SizedBox(height: 14),
          _buildSlotGroup('SESI PAGI', morning),
          _buildSlotGroup('SESI SIANG', afternoon),
          _buildSlotGroup('SESI MALAM', evening),
        ],
      ),
    );
  }

  Widget _buildSlotGroup(String title, List<Map<String, dynamic>> slots) {
    if (slots.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: AppColors.textGrey,
          ),
        ),
        const SizedBox(height: 8),
        ...slots.map(_buildSlotRow),
      ],
    );
  }

  Widget _buildSlotRow(Map<String, dynamic> slot) {
    final status = slot['status'] as String;

    Color statusColor;
    Color background;
    IconData statusIcon;
    String statusText;

    switch (status) {
      case 'booked':
        statusColor = AppColors.greenBadge;
        background = AppColors.greenLight;
        statusIcon = Icons.check_circle_outline;
        statusText = slot['customer'];
        break;
      case 'booking':
        statusColor = AppColors.orangeAccent;
        background = AppColors.orangeAccent.withOpacity(0.08);
        statusIcon = Icons.pending_outlined;
        statusText = slot['customer'];
        break;
      case 'locked':
        statusColor = AppColors.redAccent;
        background = AppColors.surfaceGrey;
        statusIcon = Icons.lock_outline;
        statusText = 'Slot dikunci';
        break;
      default:
        statusColor = AppColors.primary;
        background = AppColors.greenLight.withOpacity(0.5);
        statusIcon = Icons.radio_button_unchecked;
        statusText = 'Tersedia';
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 7),
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 9),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: statusColor.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 48,
            child: Text(
              slot['time'],
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
          ),
          Icon(statusIcon, size: 14, color: statusColor),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  statusText,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textDark,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Rp ${(slot['price'] as int).toString()} • ${slot['duration']} jam',
                  style: const TextStyle(fontSize: 10, color: AppColors.textGrey),
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            padding: EdgeInsets.zero,
            icon: const Icon(Icons.more_vert, size: 19),
            onSelected: (value) => _handleSlotAction(slot, value),
            itemBuilder: (context) => [
              if (status == 'available')
                const PopupMenuItem(
                  value: 'book',
                  child: Text('Buat booking'),
                ),
              if (status == 'available')
                const PopupMenuItem(
                  value: 'lock',
                  child: Text('Kunci slot'),
                ),
              if (status == 'locked')
                const PopupMenuItem(
                  value: 'unlock',
                  child: Text('Buka slot'),
                ),
              if (status == 'booked' || status == 'booking')
                const PopupMenuItem(
                  value: 'cancel',
                  child: Text('Batalkan booking'),
                ),
              const PopupMenuItem(
                value: 'price',
                child: Text('Ubah tarif'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _handleSlotAction(Map<String, dynamic> slot, String action) {
    setState(() {
      switch (action) {
        case 'book':
          slot['status'] = 'booked';
          slot['customer'] = 'Booking Manual Admin';
          _showMessage('Slot berhasil dibuatkan booking');
          break;
        case 'lock':
          slot['status'] = 'locked';
          slot['customer'] = 'Slot dikunci';
          _showMessage('Slot berhasil dikunci');
          break;
        case 'unlock':
          slot['status'] = 'available';
          slot['customer'] = 'Slot tersedia';
          _showMessage('Slot berhasil dibuka kembali');
          break;
        case 'cancel':
          slot['status'] = 'available';
          slot['customer'] = 'Slot tersedia';
          _showMessage('Booking dibatalkan');
          break;
        case 'price':
          _showSingleSlotPriceDialog(slot);
          break;
      }
    });
  }

  void _lockAvailableSlots() {
    setState(() {
      for (final slot in _slots) {
        if (slot['status'] == 'available') {
          slot['status'] = 'locked';
          slot['customer'] = 'Slot dikunci';
        }
      }
    });
    _showMessage('Semua slot tersedia berhasil dikunci');
  }

  void _unlockSlots() {
    setState(() {
      for (final slot in _slots) {
        if (slot['status'] == 'locked') {
          slot['status'] = 'available';
          slot['customer'] = 'Slot tersedia';
        }
      }
    });
    _showMessage('Semua slot terkunci berhasil dibuka');
  }

  void _showTariffDialog() {
    final controller = TextEditingController(text: '65000');

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Atur Tarif Lapangan'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Tarif per jam',
            prefixText: 'Rp ',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              final price = int.tryParse(controller.text);
              if (price == null || price <= 0) return;

              setState(() {
                for (final slot in _slots) {
                  if (slot['status'] == 'available') {
                    slot['price'] = price;
                  }
                }
              });
              Navigator.pop(dialogContext);
              _showMessage('Tarif slot tersedia berhasil diperbarui');
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _showSingleSlotPriceDialog(Map<String, dynamic> slot) {
    final controller = TextEditingController(
      text: slot['price'].toString(),
    );

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Tarif Slot ${slot['time']}'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Tarif per jam',
            prefixText: 'Rp ',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              final price = int.tryParse(controller.text);
              if (price == null || price <= 0) return;

              setState(() => slot['price'] = price);
              Navigator.pop(dialogContext);
              _showMessage('Tarif slot berhasil diperbarui');
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _showAddBlockDialog() {
    final timeController = TextEditingController();
    final priceController = TextEditingController(text: '65000');
    int duration = 1;

    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Tambah Slot Khusus'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: timeController,
                decoration: const InputDecoration(
                  labelText: 'Jam mulai (contoh 12:00)',
                ),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<int>(
                value: duration,
                decoration: const InputDecoration(labelText: 'Durasi'),
                items: [1, 2, 3].map((value) {
                  return DropdownMenuItem(
                    value: value,
                    child: Text('$value jam'),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setDialogState(() => duration = value);
                  }
                },
              ),
              const SizedBox(height: 10),
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Tarif',
                  prefixText: 'Rp ',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                final time = timeController.text.trim();
                final price = int.tryParse(priceController.text);

                final validTime = RegExp(
                  r'^([01]\d|2[0-3]):[0-5]\d$',
                ).hasMatch(time);

                if (!validTime || price == null || price <= 0) {
                  _showMessage('Masukkan jam dan tarif yang valid');
                  return;
                }

                final exists = _slots.any((s) => s['time'] == time);
                if (exists) {
                  _showMessage('Jam tersebut sudah memiliki slot');
                  return;
                }

                setState(() {
                  _slots.add({
                    'time': time,
                    'duration': duration,
                    'customer': 'Slot tersedia',
                    'status': 'available',
                    'price': price,
                  });
                  _slots.sort(
                    (a, b) => (a['time'] as String).compareTo(b['time'] as String),
                  );
                });

                Navigator.pop(dialogContext);
                _showMessage('Slot khusus berhasil ditambahkan');
              },
              child: const Text('Tambah'),
            ),
          ],
        ),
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
          const Text(
            'KONDISI LAPANGAN TERKINI',
            style: TextStyle(
              fontSize: 10,
              color: AppColors.textGrey,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _courtConditionCard('Lapangan 1', 'Siap Pakai'),
              const SizedBox(width: 8),
              _courtConditionCard('Lapangan 2', 'Berlangsung'),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.greenLight,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: AppColors.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _dynamicMode
                        ? 'Mode tarif dinamis aktif. Tarif dapat disesuaikan berdasarkan kebijakan GOR.'
                        : 'Mode tarif dinamis nonaktif. Tarif mengikuti pengaturan manual.',
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textDark,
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

  Widget _courtConditionCard(String title, String status) {
    return Expanded(
      child: Container(
        height: 85,
        decoration: BoxDecoration(
          color: AppColors.primaryDark,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.sports_tennis, color: Colors.white70, size: 23),
            const SizedBox(height: 4),
            Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 11),
            ),
            Text(
              status,
              style: const TextStyle(color: Colors.white70, fontSize: 9),
            ),
          ],
        ),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}