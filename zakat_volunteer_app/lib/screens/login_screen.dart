import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zakat_volunteer_app/screens/otp_screen.dart';
import 'package:zakat_volunteer_app/screens/registration_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String _userType = 'volunteer'; // 'volunteer' or 'admin'
  bool _showPassword = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(),
              const SizedBox(height: 48),
              _buildUserTypeSelector(),
              const SizedBox(height: 24),
              _userType == 'volunteer' ? _buildVolunteerForm(context) : _buildAdminForm(context),
              const SizedBox(height: 16),
              _buildRegistrationLink(context),
              const SizedBox(height: 16),
              _buildHelpLink(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFF111111), width: 2),
          ),
          child: const Icon(Icons.volunteer_activism, size: 36, color: Color(0xFF111111)),
        ),
        const SizedBox(height: 16),
        Text(
          'Selamat Datang Kembali',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF111111),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Masuk untuk melanjutkan aktivitas kerelawanan Anda.',
          textAlign: TextAlign.center,
          style: GoogleFonts.inter(
            fontSize: 16,
            color: const Color(0xFF888888),
          ),
        ),
      ],
    );
  }

  Widget _buildUserTypeSelector() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEAEAEA),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _userType = 'volunteer'),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _userType == 'volunteer' ? const Color(0xFF4A90E2) : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Relawan',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: _userType == 'volunteer' ? Colors.white : const Color(0xFF888888),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _userType = 'admin'),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _userType == 'admin' ? const Color(0xFF4A90E2) : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Admin',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: _userType == 'admin' ? Colors.white : const Color(0xFF888888),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVolunteerForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Nomor WhatsApp',
          style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextField(
          keyboardType: TextInputType.phone,
          decoration: InputDecoration(
            hintText: '81234567890',
            prefixIcon: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('+62', style: TextStyle(fontSize: 16)),
                  const SizedBox(width: 8),
                  Container(
                    width: 1,
                    height: 24,
                    color: const Color(0xFFCCCCCC),
                  ),
                ],
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF111111), width: 2),
            ),
          ),
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OtpScreen()));
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF4A90E2),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text('Masuk dengan WhatsApp', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }

  Widget _buildAdminForm(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Email',
          style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextField(
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            hintText: 'Masukkan email admin',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF111111), width: 2),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Password',
          style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextField(
          obscureText: !_showPassword,
          decoration: InputDecoration(
            hintText: 'Masukkan password',
            suffixIcon: IconButton(
              icon: Icon(_showPassword ? Icons.visibility_off : Icons.visibility),
              onPressed: () => setState(() => _showPassword = !_showPassword),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF111111), width: 2),
            ),
          ),
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () {
            // For now, admin login will also go to the main list screen.
            // Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const MuzakkiListScreen()));
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF4A90E2),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text('Login', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
   Widget _buildRegistrationLink(BuildContext context) {
    return TextButton(
      onPressed: () {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RegistrationScreen()));
      },
      child: const Text.rich(
        TextSpan(
          text: 'Belum punya akun? ',
          style: TextStyle(color: Colors.black),
          children: [
            TextSpan(
              text: 'Daftar',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF4A90E2),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHelpLink() {
    return TextButton(
      onPressed: () {},
      child: const Text(
        'Butuh Bantuan?',
        style: TextStyle(color: Color(0xFF4A90E2), decoration: TextDecoration.underline),
      ),
    );
  }
}
