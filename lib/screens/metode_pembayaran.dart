
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'pembayaran_berhasil.dart';

class MetodePembayaranScreen extends StatefulWidget {
  final int totalPrice;
  final String courtName;
  final String date;
  final String time;
  final int duration;

  const MetodePembayaranScreen({
    super.key,
    required this.totalPrice,
    required this.courtName,
    required this.date,
    required this.time,
    required this.duration,
  });

  @override
  State<MetodePembayaranScreen> createState() =>
      _MetodePembayaranScreenState();
}

class _MetodePembayaranScreenState
    extends State<MetodePembayaranScreen> {
  String _selectedMethod = 'QRIS';

  final List<Map<String, dynamic>> _paymentMethods = [
    {
      'category': 'QRIS',
      'name': 'QRIS',
      'description': 'Scan QR menggunakan aplikasi pembayaran',
      'icon': Icons.qr_code_2,
      'color': Colors.blue,
    },
    {
      'category': 'Transfer Bank',
      'name': 'BCA Virtual Account',
      'description': 'Pembayaran melalui Bank BCA',
      'icon': Icons.account_balance,
      'color': Colors.blue,
    },
    {
      'category': 'Transfer Bank',
      'name': 'BRI Virtual Account',
      'description': 'Pembayaran melalui Bank BRI',
      'icon': Icons.account_balance,
      'color': Colors.blueAccent,
    },
    {
      'category': 'Transfer Bank',
      'name': 'BNI Virtual Account',
      'description': 'Pembayaran melalui Bank BNI',
      'icon': Icons.account_balance,
      'color': Colors.orange,
    },
    {
      'category': 'Transfer Bank',
      'name': 'Mandiri Virtual Account',
      'description': 'Pembayaran melalui Bank Mandiri',
      'icon': Icons.account_balance,
      'color': Colors.indigo,
    },
    {
      'category': 'E-Wallet',
      'name': 'GoPay',
      'description': 'Pembayaran menggunakan GoPay',
      'icon': Icons.account_balance_wallet,
      'color': Colors.blue,
    },
    {
      'category': 'E-Wallet',
      'name': 'OVO',
      'description': 'Pembayaran menggunakan OVO',
      'icon': Icons.account_balance_wallet,
      'color': Colors.deepPurple,
    },
    {
      'category': 'E-Wallet',
      'name': 'DANA',
      'description': 'Pembayaran menggunakan DANA',
      'icon': Icons.account_balance_wallet,
      'color': Colors.lightBlue,
    },
    {
      'category': 'E-Wallet',
      'name': 'ShopeePay',
      'description': 'Pembayaran menggunakan ShopeePay',
      'icon': Icons.account_balance_wallet,
      'color': Colors.deepOrange,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.textDark,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Metode Pembayaran',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 17,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildOrderSummary(),
            const SizedBox(height: 20),
            const Text(
              'Pilih Metode Pembayaran',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 14),
            _buildPaymentSection('QRIS'),
            const SizedBox(height: 16),
            _buildPaymentSection('Transfer Bank'),
            const SizedBox(height: 16),
            _buildPaymentSection('E-Wallet'),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.greenLight,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.shield_outlined,
                    color: AppColors.primary,
                    size: 20,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Pembayaran aman dan mudah. '
                      'Pastikan metode pembayaran yang dipilih sudah benar.',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildOrderSummary() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ringkasan Pesanan',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 14),
          _summaryRow('Lapangan', widget.courtName),
          _summaryRow('Tanggal', widget.date),
          _summaryRow('Waktu', widget.time),
          _summaryRow('Durasi', '${widget.duration} Jam'),
          const Divider(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Pembayaran',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                ),
              ),
              Text(
                'Rp ${_formatPrice(widget.totalPrice)}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.textGrey,
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentSection(String category) {
    final methods = _paymentMethods
        .where((method) => method['category'] == category)
        .toList();

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            category,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 10),
          ...methods.map((method) {
            final selected = _selectedMethod == method['name'];

            return GestureDetector(
              onTap: () {
                setState(() {
                  _selectedMethod = method['name'];
                });
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: selected
                      ? AppColors.greenLight
                      : AppColors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: selected
                        ? AppColors.primary
                        : AppColors.borderGrey,
                    width: selected ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: (method['color'] as Color)
                            .withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        method['icon'] as IconData,
                        color: method['color'] as Color,
                        size: 23,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            method['name'] as String,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textDark,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            method['description'] as String,
                            style: const TextStyle(
                              fontSize: 10,
                              color: AppColors.textGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      selected
                          ? Icons.radio_button_checked
                          : Icons.radio_button_off,
                      color: selected
                          ? AppColors.primary
                          : AppColors.textGrey,
                      size: 21,
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => PembayaranBerhasilScreen(
                  totalPrice: widget.totalPrice,
                  courtName: widget.courtName,
                  date: widget.date,
                  time: widget.time,
                  duration: widget.duration,
                  paymentMethod: _selectedMethod,
                  transactionId:
                      'TRX-${DateTime.now().millisecondsSinceEpoch}',
                ),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            'Bayar Sekarang • Rp ${_formatPrice(widget.totalPrice)}',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  String _formatPrice(int price) {
    return price.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    );
  }
}
