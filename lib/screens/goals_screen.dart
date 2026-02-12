import 'package:flutter/material.dart';
import 'package:assignment_1/screens/gender_screen.dart';

class GoalsScreen extends StatefulWidget {
  const GoalsScreen({super.key});

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  final List<Map<String, dynamic>> _goals = [
    {'emoji': '🍉', 'name': 'Weight loss', 'selected': true},
    {'emoji': '🛏️', 'name': 'Better sleeping habit', 'selected': true},
    {'emoji': '🥑', 'name': 'Track my nutrition', 'selected': false},
    {'emoji': '💪', 'name': 'Improve overall fitness', 'selected': false},
  ];

  void _toggleSelection(int index) {
    setState(() {
      _goals[index]['selected'] = !_goals[index]['selected'];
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
              value: 7 / 12,
              backgroundColor: Colors.grey[300],
              valueColor:
                  AlwaysStoppedAnimation<Color>(Colors.deepPurple[400]!),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
               Navigator.of(context).push(MaterialPageRoute(builder: (context) => const GenderScreen()));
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
              'STEP 7/12',
              style: TextStyle(
                color: Colors.deepPurple[400],
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              "Let us know how we\ncan help you",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
             const SizedBox(height: 8),
            const Text(
              "You always can change this later",
              style: TextStyle(color: Colors.black54, fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            Expanded(
              flex: 3,
              child: ListView.builder(
                itemCount: _goals.length,
                itemBuilder: (context, index) {
                  final goal = _goals[index];
                  return GestureDetector(
                    onTap: () => _toggleSelection(index),
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: goal['selected'] ? (index % 2 == 0 ? Colors.pink[100] : Colors.indigo[300]) : Colors.white,
                        borderRadius: BorderRadius.circular(24),
                         border: Border.all(
                          color: goal['selected']
                              ? Colors.transparent
                              : Colors.grey[300]!,
                        ),
                      ),
                      child: Row(
                        children: [
                          Text(goal['emoji'], style: const TextStyle(fontSize: 24)),
                          const SizedBox(width: 16),
                          Text(goal['name'],
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: goal['selected'] ? Colors.white : Colors.black,
                              )),
                          const Spacer(),
                          Container(
                            width: 24, height: 24,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: goal['selected'] ? Colors.white : Colors.grey[200],
                              border: goal['selected'] ? null : Border.all(color: Colors.grey[400]!)
                            ),
                            child: goal['selected'] ? Icon(Icons.check, color: Colors.deepPurple[400], size: 16) : null
                          )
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
                   Navigator.of(context).push(MaterialPageRoute(builder: (context) => const GenderScreen()));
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
