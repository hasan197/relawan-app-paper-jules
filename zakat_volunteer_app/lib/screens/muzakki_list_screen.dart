import 'package:flutter/material.dart';
import 'package:zakat_volunteer_app/widgets/muzakki_card.dart';

class MuzakkiListScreen extends StatelessWidget {
  const MuzakkiListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Prospek Muzakki'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildSearchBarAndFilter(),
            const SizedBox(height: 24),
            Expanded(
              child: _buildMuzakkiList(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildSearchBarAndFilter() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Cari nama muzakki...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF111111), width: 2),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.filter_list),
          style: IconButton.styleFrom(
            side: const BorderSide(color: Color(0xFF111111), width: 2),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.all(16),
          ),
        ),
      ],
    );
  }

  Widget _buildMuzakkiList() {
    return ListView(
      children: const [
        MuzakkiCard(
          name: 'Ahmad Subagja',
          info: '+62 812 3456 7890',
          status: 'Proses',
          statusColor: Color(0xFF007AFF),
        ),
        MuzakkiCard(
          name: 'Siti Nurhaliza',
          info: 'Jakarta Selatan',
          status: 'Selesai',
          statusColor: Colors.green,
        ),
        MuzakkiCard(
          name: 'Budi Santoso',
          info: 'Surabaya Timur',
          status: 'Tertunda',
          statusColor: Color(0xFFFFC700),
        ),
      ],
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
        BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Prospek'),
        BottomNavigationBarItem(icon: Icon(Icons.add_circle), label: 'Tambah'),
        BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notifikasi'),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
      ],
      currentIndex: 1, // Highlight the 'Prospek' tab
      selectedItemColor: const Color(0xFF4891e5),
    );
  }
}
