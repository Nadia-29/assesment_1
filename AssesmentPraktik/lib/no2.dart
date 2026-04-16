import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

void main() => runApp(const MaterialApp(home: SkeletonListScene()));

class SkeletonListScene extends StatelessWidget {
  const SkeletonListScene({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("List Shimmer Effect")),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: ListTile(
              leading: const CircleAvatar(backgroundColor: Colors.white),
              title: Container(height: 15, color: Colors.white),
              subtitle: Container(height: 10, color: Colors.white, margin: const EdgeInsets.only(top: 5)),
            ),
          );
        },
      ),
    );
  }
}