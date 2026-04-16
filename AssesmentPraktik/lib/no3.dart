import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

void main() => runApp(const MaterialApp(home: FinalProfilePage()));

class FinalProfilePage extends StatefulWidget {
  const FinalProfilePage({super.key});

  @override
  State<FinalProfilePage> createState() => _FinalProfilePageState();
}

class _FinalProfilePageState extends State<FinalProfilePage> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Simulasi Fetching Data
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _isLoading = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Profile")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: _isLoading ? buildSkeleton(context) : buildProfile(context),
      ),
    );
  }

  
  Widget buildSkeleton(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Column(
        children: [
          const CircleAvatar(radius: 50, backgroundColor: Colors.white),
          const SizedBox(height: 20),
          Container(width: 200, height: 20, color: Colors.white),
          const SizedBox(height: 10),
          Container(width: 150, height: 15, color: Colors.white),
        ],
      ),
    );
  }

  Widget buildProfile(BuildContext context) {
    return Column(
      children: const [
        CircleAvatar(
          radius: 50, 
        ),
        SizedBox(height: 20),
        Text("Nadia Syahida", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        SizedBox(height: 10),
        Text("D3 Sistem Informasi", style: TextStyle(fontSize: 16, color: Colors.grey)),
        Divider(height: 40),
        ListTile(leading: Icon(Icons.email), title: Text("nadia@student.telkomuniversity.ac.id")),
        ListTile(leading: Icon(Icons.school), title: Text("Sistem Informasi - Semester 4")),
      ],
    );
  }
}