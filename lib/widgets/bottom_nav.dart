import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SilmaBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final bool isMitra;

  const SilmaBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.isMitra = false,
  });

  @override
  Widget build(BuildContext context) {
    final items = isMitra ? _mitraItems() : _playerItems();

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 8),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (i) {
              final item = items[i];
              final selected = i == currentIndex;

              return GestureDetector(
                onTap: () => onTap(i),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (item['badge'] != null)
                      Stack(
                        children: [
                          Icon(
                            item['icon'] as IconData,
                            color: selected
                                ? AppColors.primary
                                : AppColors.textGrey,
                            size: 24,
                          ),
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: const BoxDecoration(
                                color: AppColors.redAccent,
                                shape: BoxShape.circle,
                              ),
                              child: Text(
                                '${item['badge']}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    else
                      Icon(
                        item['icon'] as IconData,
                        color: selected
                            ? AppColors.primary
                            : AppColors.textGrey,
                        size: 24,
                      ),
                    const SizedBox(height: 2),
                    Text(
                      item['label'] as String,
                      style: TextStyle(
                        fontSize: 11,
                        color: selected
                            ? AppColors.primary
                            : AppColors.textGrey,
                        fontWeight: selected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _playerItems() => [
        {'icon': Icons.home_outlined, 'label': 'Beranda'},
        {'icon': Icons.calendar_today_outlined, 'label': 'Booking'},
        {'icon': Icons.people_outline, 'label': 'Mabar'},
        {'icon': Icons.event_note_outlined, 'label': 'Jadwal Saya'},
      ];

  List<Map<String, dynamic>> _mitraItems() => [
        {'icon': Icons.dashboard_outlined, 'label': 'Dashboard'},
        {'icon': Icons.sports_tennis, 'label': 'Lapangan'},
        {'icon': Icons.inbox_outlined, 'label': 'Pesanan', 'badge': 3},
        {'icon': Icons.settings_outlined, 'label': 'Pengaturan'},
      ];
}