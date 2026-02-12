import 'package:flutter/material.dart';
import 'package:assignment_1/screens/goals_screen.dart';

class InterestsScreen extends StatefulWidget {
  const InterestsScreen({super.key});

  @override
  State<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends State<InterestsScreen> {
  final List<Map<String, dynamic>> _interests = [
    {'emoji': '🍉', 'name': 'Nutrition', 'selected': false},
    {'emoji': '🌾', 'name': 'Organic', 'selected': false},
    {'emoji': '🌿', 'name': 'Meditation', 'selected': false},
    {'emoji': '🏂', 'name': 'Sports', 'selected': true},
    {'emoji': '🚭', 'name': 'Smoke Free', 'selected': false},
    {'emoji': '😴', 'name': 'Sleep', 'selected': false},
    {'emoji': '💪', 'name': 'Health', 'selected': false},
    {'emoji': '🏃', 'name': 'Running', 'selected': true},
    {'emoji': '🥑', 'name': 'Vegan', 'selected': true},
  ];

  void _toggleSelection(int index) {
    setState(() {
      _interests[index]['selected'] = !_interests[index]['selected'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Container(
          height: 8,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: 6 / 12,
              backgroundColor: Colors.grey[300],
              valueColor:
                  AlwaysStoppedAnimation<Color>(Colors.deepPurple[400]!),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
               Navigator.of(context).push(MaterialPageRoute(builder: (context) => const GoalsScreen()));
            },
            child: Text(
              'Skip',
              style: TextStyle(color: Colors.deepPurple[400], fontSize: 16),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 24),
            Text(
              'STEP 6/12',
              style: TextStyle(
                color: Colors.deepPurple[400],
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              "Time to customize\nyour interest",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            Expanded(
              flex: 4,
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                ),
                itemCount: _interests.length,
                itemBuilder: (context, index) {
                  final interest = _interests[index];
                  return GestureDetector(
                    onTap: () => _toggleSelection(index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: interest['selected']
                            ? Colors.deepPurple[100]
                            : Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: interest['selected']
                              ? Colors.transparent
                              : Colors.grey[300]!,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(interest['emoji'],
                              style: const TextStyle(fontSize: 32)),
                          const SizedBox(height: 8),
                          Text(interest['name'],
                              style: const TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                   Navigator.of(context).push(MaterialPageRoute(builder: (context) => const GoalsScreen()));
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.deepPurple[400],
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Continue',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
            const Spacer(flex: 1),
          ],
        ),
      ),
    );
  }
}
