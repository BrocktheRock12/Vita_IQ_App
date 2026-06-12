import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

void main() {
  runApp(const VitaminTrackerApp());
}

class VitaminTrackerApp extends StatelessWidget {
  const VitaminTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Vitamin Tracker',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

// =========================
// Screen 1
// =========================

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Current Vitamin Intake'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ManualInputScreen(),
                    ),
                  );
                },
                child: const Text('Manual Input'),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CameraInputScreen(),
                    ),
                  );
                },
                child: const Text('Camera Input'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =========================
// Screen 2
// =========================

class ManualInputScreen extends StatefulWidget {
  const ManualInputScreen({super.key});

  @override
  State<ManualInputScreen> createState() => _ManualInputScreenState();
}

class _ManualInputScreenState extends State<ManualInputScreen> {
  final List<String> vitamins = [
    'Vitamin D',
    'Vitamin B12',
    'Vitamin C',
    'Magnesium',
    'Zinc',
    'Fish Oil',
    'Creatine',
    'Protein Powder',
    'Ashwagandha',
    'Multivitamin',
  ];

  final Set<String> selectedItems = {};

  String searchText = '';

  Future<void> saveSelections() async {
    final directory = await getApplicationDocumentsDirectory();

    final file = File('${directory.path}/vitamin_intake.txt');

    await file.writeAsString(selectedItems.join('\n'));
  }

  @override
  Widget build(BuildContext context) {
    final filtered = vitamins.where((item) {
      return item.toLowerCase().contains(searchText.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Current Vitamin Intake'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: const InputDecoration(
                hintText: 'Search vitamins...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),
            const SizedBox(height: 16),

            Expanded(
              child: ListView.builder(
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final item = filtered[index];

                  return CheckboxListTile(
                    title: Text(item),
                    value: selectedItems.contains(item),
                    onChanged: (value) {
                      setState(() {
                        if (value == true) {
                          selectedItems.add(item);
                        } else {
                          selectedItems.remove(item);
                        }
                      });
                    },
                  );
                },
              ),
            ),

            if (selectedItems.isNotEmpty)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () async {
                    await saveSelections();

                    if (!context.mounted) return;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DashboardScreen(
                          selectedItems: selectedItems.toList(),
                        ),
                      ),
                    );
                  },
                  child: const Text('Continue'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// =========================
// Screen 3
// =========================

class DashboardScreen extends StatelessWidget {
  final List<String> selectedItems;

  const DashboardScreen({super.key, required this.selectedItems});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Selected Supplements',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            Expanded(
              child: ListView(
                children: selectedItems
                    .map(
                      (item) => ListTile(
                        leading: const Icon(Icons.check_circle),
                        title: Text(item),
                      ),
                    )
                    .toList(),
              ),
            ),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                    (route) => false,
                  );
                },
                child: const Text('Return to Home'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =========================
// Screen 4
// =========================

class CameraInputScreen extends StatelessWidget {
  const CameraInputScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Camera Input'), centerTitle: true),
      body: const Center(
        child: Text(
          'Camera functionality will be added here.',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
