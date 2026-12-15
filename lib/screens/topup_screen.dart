import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TopUpScreen extends StatefulWidget {
  const TopUpScreen({super.key});

  @override
  State<TopUpScreen> createState() => _TopUpScreenState();
}

class _TopUpScreenState extends State<TopUpScreen> {
  int _selectedPackage = 2; // default Weekend Smash
  final _customCtrl = TextEditingController(text: '200.000');

  final List<Map<String, dynamic>> _packages = [
    {
      'tag': 'CASUAL PLAY',
      'price': 50000,
      'label': 'Rp 50.000',
      'bonus': '+50 Poin',
      'extra': null,
      'badge': null,
      'popular': false,
    },
    {
      'tag': 'REGULAR SPARRING',
      'price': 100000,
      'label': 'Rp 100.000',
      'bonus': '+120 Poin',
      'extra': null,
      'badge': null,
      'popular': false,
    },
    {
      'tag': 'WEEKEND SMASH',
      'price': 200000,
      'label': 'Rp 200.000',
      'bonus': '+300 Poin',
      'extra': 'Voucher Sewa Rp 10rb',
      'badge': 'POPULER',
      'popular': true,
    },
    {
      'tag': 'MABAR SQUAD',
      'price': 300000,
      'label': 'Rp 300.000',
      'bonus': '+500 Poin',
      'extra': null,
      'badge': null,
      'popular': false,
    },
    {
      'tag': 'TOURNAMENT PRO',
      'price': 500000,
      'label': 'Rp 500.000',
      'bonus': '+1.000 Poin',
      'extra': 'Free Kok Samurai',
      'badge': 'BEST VALUE',
      'popular': false,
    },
    {
      'tag': 'CLUB CHAMPION',
      'price': 1000000,
      'label': 'Rp 1.000.000',
      'bonus': 'VIP Pass 1 Bln',
      'extra': null,
      'badge': null,
      'popular': false,
    },
  ];

  @override
  void dispose() {
    _customCtrl.dispose();
    super.dispose();
  }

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
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('SILMAPAY DOMPET',
                style: TextStyle(
                    fontSize: 10, color: AppColors.textGrey)),
            Text('Top Up Saldo',
                style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.receipt_long_outlined,
                color: AppColors.textGrey),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.help_outline,
                color: AppColors.textGrey),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildBalanceCard(),
            _buildPackages(),
            _buildCustomInput(),
            _buildPayButton(context),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildBalanceCard() {
    return Container(
      margin: const EdgeInsets.all(14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderGrey),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 6)
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('SALDO SILMAPAY SAAT INI',
                      style: TextStyle(
                          fontSize: 10, color: AppColors.textGrey)),
                  SizedBox(height: 4),
                  Text('Rp 185.000',
                      style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textDark)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.circle,
                        color: AppColors.accent, size: 8),
                    SizedBox(width: 4),
                    Text('SILMA ELITE',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Text('Fajar Pratama',
              style: TextStyle(
                  fontSize: 12, color: AppColors.textGrey)),
          const SizedBox(height: 10),
          const Divider(height: 1),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.bolt,
                      color: AppColors.goldAccent, size: 14),
                  Text(' Koin Reward: 1.450 Pts',
                      style: TextStyle(
                          fontSize: 12, color: AppColors.textDark)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.greenLight,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text('Gratis Admin 3x lagi',
                    style: TextStyle(
                        fontSize: 10, color: AppColors.primary)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPackages() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Pilih Nominal Top Up',
              style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark)),
          const Text('Dapatkan bonus poin & kupon sewa lapangan',
              style: TextStyle(
                  fontSize: 11, color: AppColors.textGrey)),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.surfaceGrey,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.borderGrey),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.flash_on_outlined,
                        size: 12, color: AppColors.primary),
                    SizedBox(width: 3),
                    Text('Instan\nMasuk',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 9, color: AppColors.primary)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.8,
            ),
            itemCount: _packages.length,
            itemBuilder: (_, i) {
              final p = _packages[i];
              final sel = i == _selectedPackage;
              return GestureDetector(
                onTap: () => setState(() => _selectedPackage = i),
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: sel
                        ? AppColors.primary
                        : AppColors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: sel
                          ? AppColors.primary
                          : AppColors.borderGrey,
                      width: sel ? 2 : 1,
                    ),
                    boxShadow: sel
                        ? [
                            BoxShadow(
                                color: AppColors.primary
                                    .withOpacity(0.3),
                                blurRadius: 8)
                          ]
                        : null,
                  ),
                  child: Stack(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p['tag'] as String,
                              style: TextStyle(
                                  fontSize: 9,
                                  color: sel
                                      ? Colors.white70
                                      : AppColors.textGrey,
                                  fontWeight: FontWeight.w600)),
                          const SizedBox(height: 4),
                          Text(p['label'] as String,
                              style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: sel
                                      ? Colors.white
                                      : AppColors.textDark)),
                          Row(
                            children: [
                              Icon(Icons.add_circle_outline,
                                  size: 12,
                                  color: sel
                                      ? Colors.white70
                                      : AppColors.greenBadge),
                              const SizedBox(width: 3),
                              Text(p['bonus'] as String,
                                  style: TextStyle(
                                      fontSize: 11,
                                      color: sel
                                          ? Colors.white
                                          : AppColors.greenBadge)),
                            ],
                          ),
                          if (p['extra'] != null)
                            Text(p['extra'] as String,
                                style: TextStyle(
                                    fontSize: 9,
                                    color: sel
                                        ? Colors.white70
                                        : AppColors.primary)),
                        ],
                      ),
                      if (p['badge'] != null)
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 2),
                            decoration: BoxDecoration(
                              color: p['popular'] as bool
                                  ? AppColors.accent
                                  : AppColors.goldAccent,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(p['badge'] as String,
                                style: const TextStyle(
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87)),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCustomInput() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Atau masukkan nominal lain',
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textDark)),
          const SizedBox(height: 8),
          TextFormField(
            controller: _customCtrl,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              prefixText: 'Rp  ',
              prefixStyle: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark),
              suffixIcon: GestureDetector(
                onTap: () =>
                    setState(() => _customCtrl.clear()),
                child: const Padding(
                  padding: EdgeInsets.only(right: 12),
                  child: Text('Hapus',
                      style: TextStyle(
                          fontSize: 12,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600)),
                ),
              ),
              suffixIconConstraints: const BoxConstraints(
                  maxHeight: 50, minWidth: 50),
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
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                      color: AppColors.primary, width: 2)),
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14, vertical: 14),
            ),
          ),
          const SizedBox(height: 6),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Min. Top Up Rp 20.000',
                  style: TextStyle(
                      fontSize: 10, color: AppColors.textGrey)),
              Text('Maks. Saldo Rp 10.000.000',
                  style: TextStyle(
                      fontSize: 10, color: AppColors.textGrey)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPayButton(BuildContext context) {
    final pkg = _packages[_selectedPackage];
    return Padding(
      padding: const EdgeInsets.all(14),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                    'Top Up ${pkg['label']} berhasil! ${pkg['bonus']} ditambahkan.'),
                backgroundColor: AppColors.primary,
              ),
            );
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14)),
          ),
          child: Text(
            'Top Up ${pkg['label']}',
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
