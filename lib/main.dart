import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart'; // [API 1: Import Package]
import 'detail_page.dart'; 

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFE6E6FA),
      ),
      home: const HealthDashboard(),
    );
  }
}

class HealthDashboard extends StatefulWidget {
  const HealthDashboard({super.key});

  @override
  State<HealthDashboard> createState() => _HealthDashboardState();
}

class _HealthDashboardState extends State<HealthDashboard> {
  bool _isLoading = true;

  
  final List<Map<String, dynamic>> _healthData = [
    {
      "fitur": "Detak Jantung", 
      "nilai": "75 BPM", 
      "status": "Normal", 
      "icon": Icons.favorite,
      "desc": "Detak jantung Anda berada dalam kondisi prima. Tetap jaga pola makan dan hindari stres berlebih."
    },
    {
      "fitur": "Langkah Kaki", 
      "nilai": "4.500", 
      "status": "Target: 10.000", 
      "icon": Icons.directions_run,
      "desc": "Anda telah membakar sekitar 200 kalori. Butuh sekitar 5.500 langkah lagi untuk mencapai target harian."
    },
    {
      "fitur": "Kualitas Tidur", 
      "nilai": "7 Jam", 
      "status": "Cukup", 
      "icon": Icons.bedtime,
      "desc": "Kualitas tidur yang konsisten akan membantu meningkatkan daya ingat dan sistem imun tubuh."
    },
    {
      "fitur": "Tekanan Darah", 
      "nilai": "120/80", 
      "status": "Stabil", 
      "icon": Icons.monitor_heart,
      "desc": "Tekanan darah Anda ideal. Terus pantau secara rutin setiap pagi untuk hasil yang lebih akurat."
    },
    {
      "fitur": "Jadwal Obat", 
      "nilai": "Vitamin C", 
      "status": "Sudah Diminum", 
      "icon": Icons.medication,
      "desc": "Asupan Vitamin C membantu proses pemulihan jaringan tubuh dan menjaga kesehatan kulit."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("LavenderCare", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color(0xFFE6E6FA),
      ),
      floatingActionButton: Skeleton.ignore( // [API 2: Skeleton.ignore]
        child: FloatingActionButton.extended(
          onPressed: () => setState(() => _isLoading = !_isLoading),
          label: Text(_isLoading ? "Ambil Data" : "Reset"),
          icon: Icon(_isLoading ? Icons.play_arrow : Icons.refresh),
          backgroundColor: const Color(0xFF967BB6),
          foregroundColor: Colors.white,
        ),
      ),
      body: Skeletonizer( // [API 3: Skeletonizer Widget]
        enabled: _isLoading, // [API 4: enabled property]
        effect: const ShimmerEffect( // [API 5: ShimmerEffect]
          baseColor: Color(0xFFE0E0E0), // [API 6: baseColor]
          highlightColor: Color(0xFFF3E5F5), // [API 7: highlightColor]
          duration: Duration(milliseconds: 1500), // [API 8: duration]
        ),
        child: ListView.builder(
          itemCount: _healthData.length,
          padding: const EdgeInsets.all(16),
          itemBuilder: (context, index) {
            final item = _healthData[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
                side: const BorderSide(color: Color(0xFFE0E0E0)),
              ),
              child: ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3E5F5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(item['icon'], color: const Color(0xFF967BB6)),
                ),
                title: Text(_isLoading ? BoneMock.words(2) : (item['fitur'] ?? "")), // [API 9: BoneMock.words]
                subtitle: Text(_isLoading ? BoneMock.subtitle : "${item['nilai']} • ${item['status']}"), // [API 10: BoneMock.subtitle]
                trailing: IconButton(
                  icon: const Icon(Icons.chevron_right, color: Color(0xFFBDBDBD)),
                  onPressed: _isLoading ? null : () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailHealthPage(data: item),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}