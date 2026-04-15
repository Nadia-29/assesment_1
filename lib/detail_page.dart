import 'package:flutter/material.dart';

class DetailHealthPage extends StatelessWidget {
  final Map<String, dynamic> data;

  const DetailHealthPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        title: Text("Detail ${data['fitur'] ?? 'Kesehatan'}"),
        backgroundColor: const Color(0xFFE6E6FA),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Color(0xFFF3E5F5),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  data['icon'] ?? Icons.help_outline, 
                  size: 80, 
                  color: const Color(0xFF967BB6)
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              data['fitur'] ?? "Data Tidak Ditemukan", 
              style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)
            ),
            Text(
              data['nilai'] ?? "-", 
              style: const TextStyle(fontSize: 32, color: Color(0xFF967BB6))
            ),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 20),
            const Text(
              "Analisis Kesehatan:", 
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey)
            ),
            const SizedBox(height: 10),
            
            Text(
              data['desc'] ?? "Informasi analisis belum tersedia untuk saat ini.", 
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, height: 1.5)
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF967BB6),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text("KEMBALI KE DASHBOARD"),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}