import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  final List<String> items = const [
    'Item 1',
    'Item 2',
    'Item 3',
    'Item 4',
    'Item 5',
    'Item 6',
    'Item 7',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const ItemWidget(title: 'Item 1'),
              const SizedBox(height: 16),
              const ItemWidget(title: 'Item 2'),
              const SizedBox(height: 16),
              const ItemWidget(title: 'Item 3'),
              const SizedBox(height: 16),
              const ItemWidget(title: 'Item 4'),
              const SizedBox(height: 16),
              const ItemWidget(title: 'Item 5'),
              const SizedBox(height: 16),
              const ItemWidget(title: 'Item 6'),
              const SizedBox(height: 16),
              const ItemWidget(title: 'Item 7'),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class ItemWidget extends StatelessWidget {
  const ItemWidget({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Container(
          width: double.infinity,
          height: 120,
          decoration: BoxDecoration(
            color: Colors.amber,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.black26, width: 1),
          ),
          child: Center(child: Text(title)),
        ),
      ),
    );
  }
}
