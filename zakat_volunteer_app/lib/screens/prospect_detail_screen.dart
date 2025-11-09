import 'package:flutter/material.dart';

class ProspectDetailScreen extends StatelessWidget {
  const ProspectDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Ahmad Zaky'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        shape: const Border(bottom: BorderSide(color: Color(0xFF111111), width: 2)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildStatusAndActions(),
            const SizedBox(height: 24),
            _buildContactDetailsCard(),
            const SizedBox(height: 24),
            _buildCommunicationHistoryCard(),
            const SizedBox(height: 24),
            _buildNotesCard(),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF007BFF),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Color(0xFF111111), width: 2),
                ),
              ),
              child: const Text('Ubah Status Prospek', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusAndActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF007BFF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Text('Dihubungi', style: TextStyle(color: Colors.white)),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.call),
                label: const Text('Telepon'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  side: const BorderSide(color: Color(0xFF111111), width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.chat),
                label: const Text('Kirim Pesan'),
                 style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  side: const BorderSide(color: Color(0xFF111111), width: 2),
                   shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildContactDetailsCard() {
    return _buildCard(
      title: 'Detail Kontak',
      child: Column(
        children: [
          _buildDetailRow(Icons.phone, '+62 812 3456 7890', 'Ponsel'),
          const SizedBox(height: 16),
          _buildDetailRow(Icons.email, 'ahmad.zaky@example.com', 'Email'),
           const SizedBox(height: 16),
          _buildDetailRow(Icons.person_pin, 'Sumber: Rekomendasi dari Fulan', 'Sumber Prospek'),
        ],
      ),
    );
  }

  Widget _buildCommunicationHistoryCard() {
    return _buildCard(
      title: 'Riwayat Komunikasi',
      child: Column(
        children: [
          _buildHistoryItem(Icons.call, 'Telepon keluar', '12 Agu 2023, 10:30 WIB', 'Mengkonfirmasi kesediaan untuk berzakat bulan ini.'),
          const SizedBox(height: 16),
          _buildHistoryItem(Icons.chat, 'Pesan WhatsApp', '10 Agu 2023, 15:15 WIB', 'Mengirimkan pengingat awal dan proposal program.'),
        ],
      ),
    );
  }

    Widget _buildNotesCard() {
    return _buildCard(
      title: 'Catatan',
      child: const Text('Prospek menunjukkan minat pada program pendidikan. Jadwalkan follow-up minggu depan untuk menanyakan keputusan akhir.'),
    );
  }

  Widget _buildCard({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF111111), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  static Widget _buildDetailRow(IconData icon, String title, String subtitle) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title),
            Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ],
    );
  }

    static Widget _buildHistoryItem(IconData icon, String title, String date, String description) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          backgroundColor: Colors.grey[200],
          child: Icon(icon, color: Colors.black),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(date, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 4),
              Text(description, style: const TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ],
    );
  }
}
