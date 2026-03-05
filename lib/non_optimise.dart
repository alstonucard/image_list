import 'package:flutter/material.dart';

class NonOptimiseScreen extends StatelessWidget {
  const NonOptimiseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NonOptimiseListScreen(),
    );
  }
}

class NonOptimiseListScreen extends StatelessWidget {
  const NonOptimiseListScreen({super.key});

  final int itemCount = 1000;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: List.generate(itemCount, (index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.network(
              "https://picsum.photos/seed/$index/500/300",
              fit: BoxFit.cover,
            ),
          );
        }),
      ),
    );
  }
}
