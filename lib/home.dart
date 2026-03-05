import 'package:flutter/material.dart';
import 'package:image_list_test/non_optimise.dart';
import 'package:image_list_test/optimise.dart';

class Home extends StatefulWidget {
  const Home({super.key, required this.title});

  final String title;

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Optimised'),
            Tab(text: 'Non-Optimised'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [OptimiseScreen(), NonOptimiseScreen()],
      ),
    );
  }
}
