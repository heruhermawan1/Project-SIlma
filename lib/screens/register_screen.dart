import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'main_shell.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _waCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmPassCtrl = TextEditingController();

  bool _obscurePass = true;
  bool _obscureConfirm = true;
  bool _agreeTerms = false;
  String _selectedRole = 'player';
  String _selectedLevel = 'menengah';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _waCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmPassCtrl.dispose();
    super.dispose();
  }

  String _getPasswordStrength(String pass) {
    if (pass.isEmpty) return '';
    if (pass.length < 6) return 'Lemah';
    if (pass.length < 8) return 'Sedang';
    return 'Kuat (Aman untuk Transaksi)';
  }

  Color _getPasswordColor(String pass) {
    if (pass.isEmpty) return AppColors.textLight;
    if (pass.length < 6) return AppColors.redAccent;
    if (pass.length < 8) return AppColors.orangeAccent;
    return AppColors.greenBadge;
  }

  void _register() {
    if (!_agreeTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Silakan setujui Syarat & Ketentuan terlebih dahulu'),
            backgroundColor: AppColors.redAccent),
      );
      return;
    }
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainShell()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Register',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark)),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.greenLight,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.sports_tennis,
                  color: AppColors.primary, size: 20),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header badge
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.greenLight,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.primary.withOpacity(0.3)),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.verified, color: AppColors.primary, size: 14),
                    SizedBox(width: 4),
                    Text('KOMUNITAS RESMI PBSI AFILIASI',
                        style: TextStyle(
                            fontSize: 10,
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const Text('Daftar Akun Baru',
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark)),
              const SizedBox(height: 6),
              const Text(
                '🏸 Gabung 32.400+ atlet & pecinta bulutangkis di seluruh Indonesia! Reservasi GOR, cari lawan sparring, dan lacak statistik tanding.',
                style: TextStyle(fontSize: 12, color: AppColors.textGrey),
              ),
              const SizedBox(height: 14),
              // Progress bar
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.person_outline,
                          size: 14, color: AppColors.primary),
                      SizedBox(width: 4),
                      Text('Langkah 1 dari 2: Informasi Dasar',
                          style: TextStyle(
                              fontSize: 12, color: AppColors.textGrey)),
                      Spacer(),
                      Text('50% Selesai',
                          style: TextStyle(
                              fontSize: 12,
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: 0.5,
                      backgroundColor: AppColors.borderGrey,
                      valueColor: const AlwaysStoppedAnimation(AppColors.primary),
                      minHeight: 6,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildLabel('Nama Lengkap', isRequired: true),
              const SizedBox(height: 6),
              TextFormField(
                controller: _nameCtrl,
                decoration: _inputDeco(
                    hint: 'Nama Lengkap',
                    icon: Icons.person_outline),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 14),
              _buildLabel('No. WhatsApp Aktif', isRequired: true),
              const SizedBox(height: 6),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 14),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceGrey,
                      border: Border.all(color: AppColors.borderGrey),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(10),
                        bottomLeft: Radius.circular(10),
                      ),
                    ),
                    child: const Row(
                      children: [
                        Text('🇮🇩', style: TextStyle(fontSize: 16)),
                        SizedBox(width: 4),
                        Text('+62',
                            style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.textDark)),
                        Icon(Icons.arrow_drop_down, size: 16),
                      ],
                    ),
                  ),
                  Expanded(
                    child: TextFormField(
                      controller: _waCtrl,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        hintText: '8123456789',
                        hintStyle: const TextStyle(
                            fontSize: 12, color: AppColors.textLight),
                        filled: true,
                        fillColor: AppColors.surfaceGrey,
                        border: const OutlineInputBorder(
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(10),
                            bottomRight: Radius.circular(10),
                          ),
                          borderSide:
                              BorderSide(color: AppColors.borderGrey),
                        ),
                        enabledBorder: const OutlineInputBorder(
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(10),
                            bottomRight: Radius.circular(10),
                          ),
                          borderSide:
                              BorderSide(color: AppColors.borderGrey),
                        ),
                        focusedBorder: const OutlineInputBorder(
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(10),
                            bottomRight: Radius.circular(10),
                          ),
                          borderSide:
                              BorderSide(color: AppColors.primary, width: 2),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 14),
                        suffixIcon: const Padding(
                          padding: EdgeInsets.only(right: 8),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.send_outlined,
                                  size: 14, color: AppColors.primary),
                              SizedBox(width: 2),
                              Text('Kirim OTP & e-Tiket',
                                  style: TextStyle(
                                      fontSize: 10,
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                      ),
                      validator: (v) =>
                          v == null || v.isEmpty ? 'Wajib diisi' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _buildLabel('Email Aktif', isRequired: true),
              const SizedBox(height: 6),
              TextFormField(
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: _inputDeco(
                    hint: 'Email@gmail.com',
                    icon: Icons.email_outlined),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Wajib diisi';
                  if (!v.contains('@')) return 'Email tidak valid';
                  return null;
                },
              ),
              const SizedBox(height: 14),
              _buildLabel('Peran Utama di Aplikasi'),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () =>
                          setState(() => _selectedRole = 'player'),
                      child: _roleCard(
                        title: 'Pemain / Atlet',
                        subtitle: 'Booking & Sparring',
                        icon: Icons.sports_tennis,
                        selected: _selectedRole == 'player',
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedRole = 'gor'),
                      child: _roleCard(
                        title: 'Pemilik GOR',
                        subtitle: 'Kelola Lapangan',
                        icon: Icons.business_outlined,
                        selected: _selectedRole == 'gor',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildLabel('Level Bermain Anda'),
                  const Text('Bisa diubah nanti',
                      style:
                          TextStyle(fontSize: 11, color: AppColors.textGrey)),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () =>
                          setState(() => _selectedLevel = 'pemula'),
                      child: _levelCard('Pemula', 'BEGINNER',
                          _selectedLevel == 'pemula', false),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: GestureDetector(
                      onTap: () =>
                          setState(() => _selectedLevel = 'menengah'),
                      child: _levelCard('Menengah', 'INTERMEDIATE',
                          _selectedLevel == 'menengah', true),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: GestureDetector(
                      onTap: () =>
                          setState(() => _selectedLevel = 'mahir'),
                      child: _levelCard(
                          'Mahir', 'ADVANCED', _selectedLevel == 'mahir', false),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _buildLabel('Kata Sandi', isRequired: true),
              const SizedBox(height: 6),
              TextFormField(
                controller: _passCtrl,
                obscureText: _obscurePass,
                onChanged: (v) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'kata sandi',
                  hintStyle: const TextStyle(
                      fontSize: 12, color: AppColors.textLight),
                  prefixIcon: const Icon(Icons.lock_outline,
                      color: AppColors.textGrey, size: 20),
                  suffixIcon: IconButton(
                    icon: Icon(
                        _obscurePass
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.textGrey,
                        size: 20),
                    onPressed: () =>
                        setState(() => _obscurePass = !_obscurePass),
                  ),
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
                  filled: true,
                  fillColor: AppColors.surfaceGrey,
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 12),
                ),
                validator: (v) =>
                    v == null || v.length < 6
                        ? 'Minimal 6 karakter'
                        : null,
              ),
              if (_passCtrl.text.isNotEmpty) ...[
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Text('Kekuatan Kata Sandi: ',
                        style: TextStyle(
                            fontSize: 11, color: AppColors.textGrey)),
                    Icon(Icons.check_circle,
                        size: 12,
                        color: _getPasswordColor(_passCtrl.text)),
                    const SizedBox(width: 3),
                    Text(
                      _getPasswordStrength(_passCtrl.text),
                      style: TextStyle(
                          fontSize: 11,
                          color: _getPasswordColor(_passCtrl.text),
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 14),
              _buildLabel('Konfirmasi Kata Sandi', isRequired: true),
              const SizedBox(height: 6),
              TextFormField(
                controller: _confirmPassCtrl,
                obscureText: _obscureConfirm,
                decoration: InputDecoration(
                  hintText: 'Konfirmasi kata sandi',
                  hintStyle: const TextStyle(
                      fontSize: 12, color: AppColors.textLight),
                  prefixIcon: const Icon(Icons.lock_outline,
                      color: AppColors.textGrey, size: 20),
                  suffixIcon: IconButton(
                    icon: Icon(
                        _obscureConfirm
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.textGrey,
                        size: 20),
                    onPressed: () =>
                        setState(() => _obscureConfirm = !_obscureConfirm),
                  ),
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
                  filled: true,
                  fillColor: AppColors.surfaceGrey,
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 12),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Wajib diisi';
                  if (v != _passCtrl.text) return 'Kata sandi tidak cocok';
                  return null;
                },
              ),
              const SizedBox(height: 14),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () =>
                        setState(() => _agreeTerms = !_agreeTerms),
                    child: Container(
                      width: 20,
                      height: 20,
                      margin: const EdgeInsets.only(top: 1),
                      decoration: BoxDecoration(
                        color: _agreeTerms
                            ? AppColors.primary
                            : Colors.transparent,
                        border: Border.all(
                            color: _agreeTerms
                                ? AppColors.primary
                                : AppColors.borderGrey,
                            width: 2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: _agreeTerms
                          ? const Icon(Icons.check,
                              size: 13, color: Colors.white)
                          : null,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: RichText(
                      text: const TextSpan(
                        style:
                            TextStyle(fontSize: 12, color: AppColors.textGrey),
                        children: [
                          TextSpan(text: 'Saya menyetujui '),
                          TextSpan(
                            text: 'Syarat & Ketentuan',
                            style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline),
                          ),
                          TextSpan(text: ' serta '),
                          TextSpan(
                            text: 'Kebijakan Privasi',
                            style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline),
                          ),
                          TextSpan(text: ' MySILMA.'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _register,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Daftar & Buat Akun',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold)),
                      SizedBox(width: 6),
                      Icon(Icons.arrow_forward, size: 18),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text('Atau daftar mudah dengan',
                        style: TextStyle(
                            fontSize: 12, color: AppColors.textGrey)),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 14),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Text('G',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.red)),
                label: const Text('Google',
                    style: TextStyle(
                        fontSize: 15,
                        color: AppColors.textDark,
                        fontWeight: FontWeight.w500)),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  side: const BorderSide(color: AppColors.borderGrey),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Sudah punya akun? ',
                      style: TextStyle(
                          fontSize: 13, color: AppColors.textGrey)),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Text('Masuk di sini',
                        style: TextStyle(
                            fontSize: 13,
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String label, {bool isRequired = false}) {
    return Row(
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textDark)),
        if (isRequired)
          const Text(' *',
              style: TextStyle(color: AppColors.redAccent, fontSize: 13)),
      ],
    );
  }

  InputDecoration _inputDeco({required String hint, required IconData icon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle:
          const TextStyle(fontSize: 12, color: AppColors.textLight),
      prefixIcon:
          Icon(icon, color: AppColors.textGrey, size: 20),
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.borderGrey)),
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.borderGrey)),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide:
              const BorderSide(color: AppColors.primary, width: 2)),
      filled: true,
      fillColor: AppColors.surfaceGrey,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
    );
  }

  Widget _roleCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool selected,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: selected ? AppColors.primary : AppColors.white,
        border: Border.all(
            color: selected ? AppColors.primary : AppColors.borderGrey,
            width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon,
              color: selected ? Colors.white : AppColors.textGrey, size: 28),
          const SizedBox(height: 6),
          Text(title,
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: selected ? Colors.white : AppColors.textDark)),
          Text(subtitle,
              style: TextStyle(
                  fontSize: 11,
                  color: selected
                      ? Colors.white.withOpacity(0.8)
                      : AppColors.textGrey)),
        ],
      ),
    );
  }

  Widget _levelCard(
      String title, String sub, bool selected, bool isPopular) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
      decoration: BoxDecoration(
        color: selected ? AppColors.accent : AppColors.white,
        border: Border.all(
            color: selected ? AppColors.accent : AppColors.borderGrey,
            width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          if (isPopular)
            Container(
              margin: const EdgeInsets.only(bottom: 4),
              padding:
                  const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: selected ? Colors.white : AppColors.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text('POPULER',
                  style: TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                      color: selected ? AppColors.primary : Colors.white)),
            ),
          Text(title,
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: selected ? Colors.white : AppColors.textDark)),
          Text(sub,
              style: TextStyle(
                  fontSize: 9,
                  color: selected
                      ? Colors.white.withOpacity(0.85)
                      : AppColors.textGrey)),
        ],
      ),
    );
  }
}
