import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zakat_volunteer_app/screens/registration_success_screen.dart';

class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Pendaftaran Relawan'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Buat Akun Relawan',
              style: GoogleFonts.inter(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            _buildSectionTitle('Data Diri'),
            const SizedBox(height: 16),
            _buildTextField('Nama Lengkap'),
            const SizedBox(height: 16),
            _buildTextField('Alamat Email', icon: Icons.mail),
            const SizedBox(height: 16),
            _buildTextField('Nomor Telepon', icon: Icons.phone),
            const SizedBox(height: 16),
            _buildTextField('Kata Sandi', isPassword: true, icon: Icons.lock),
            const SizedBox(height: 24),
            _buildSectionTitle('Verifikasi Akun'),
            const SizedBox(height: 8),
            const Text('Masukkan 6 digit kode OTP yang kami kirimkan ke nomor telepon Anda.'),
            const SizedBox(height: 16),
            _buildOtpInput(),
            const SizedBox(height: 24),
            _buildSectionTitle('Pilih Regu'),
            const SizedBox(height: 16),
            _buildTeamDropdown(),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                 Navigator.of(context).push(MaterialPageRoute(builder: (_) => const RegistrationSuccessScreen()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4A90E2),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text('Daftar Sekarang', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () {
                // Navigate back to login
                Navigator.of(context).pop();
              },
              child: const Text.rich(
                TextSpan(
                  text: 'Sudah punya akun? ',
                  children: [
                    TextSpan(
                      text: 'Masuk di sini',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4A90E2),
                      ),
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

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildTextField(String label, {bool isPassword = false, IconData? icon}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 8),
        TextField(
          obscureText: isPassword,
          decoration: InputDecoration(
            hintText: 'Masukkan $label',
            suffixIcon: icon != null ? Icon(icon) : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
               borderSide: const BorderSide(color: Color(0xFF111111), width: 2),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildOtpInput() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(6, (index) {
        return SizedBox(
          width: 48,
          height: 56,
          child: TextField(
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            maxLength: 1,
            decoration: InputDecoration(
              counterText: '',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF111111), width: 2),
              ),
            ),
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        );
      }),
    );
  }

  Widget _buildTeamDropdown() {
    return DropdownButtonFormField(
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF111111), width: 2),
        ),
      ),
      hint: const Text('Pilih regu awal Anda'),
      items: const [
        DropdownMenuItem(value: 'alpha', child: Text('Regu Alpha')),
        DropdownMenuItem(value: 'beta', child: Text('Regu Beta')),
        DropdownMenuItem(value: 'gamma', child: Text('Regu Gamma')),
      ],
      onChanged: (value) {},
    );
  }
}
