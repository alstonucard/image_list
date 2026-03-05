import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class OptimiseScreen extends StatelessWidget {
  const OptimiseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OptimiseListScreen(),
    );
  }
}

class OptimiseListScreen extends StatelessWidget {
  const OptimiseListScreen({super.key});

  final int itemCount = 1000;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: itemCount,
        cacheExtent: 800,
        itemBuilder: (context, index) {
          return ImageListItem(index: index); // ✅ 传 index
        },
      ),
    );
  }
}

class ImageListItem extends StatelessWidget {
  final int index;

  const ImageListItem({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: CachedNetworkImage(
        imageUrl: "https://picsum.photos/seed/$index/500/200",
        height: 200,
        width: double.infinity,
        fit: BoxFit.cover,
        placeholder: (context, url) => const SizedBox(
          height: 200,
          child: Center(child: CircularProgressIndicator()),
        ),
        errorWidget: (context, url, error) => const Icon(Icons.error),
      ),
    );
  }
}
