import 'package:flutter/material.dart';
import 'package:assignment_1/screens/notification_permission_screen.dart';

class FitnessLevelScreen extends StatefulWidget {
  const FitnessLevelScreen({super.key});

  @override
  State<FitnessLevelScreen> createState() => _FitnessLevelScreenState();
}

class _FitnessLevelScreenState extends State<FitnessLevelScreen> {
  final _pageController = PageController(viewportFraction: 0.8);
  int _currentPage = 0;

  final List<Map<String, dynamic>> _fitnessLevels = [
    {
      'title': 'Moderate Intensity',
      'description': 'I always work out regulary two or three times a week.',
      'flames': 2,
    },
    {
      'title': 'Beginner',
      'description': 'I am new to fitness and want to start slow.',
      'flames': 1,
    },
    {
      'title': 'High Intensity',
      'description': 'I am a fitness enthusiast and love a good challenge.',
      'flames': 3,
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page!.round();
      });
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
              value: 9/12, // As per other screens
              backgroundColor: Colors.grey[300],
              valueColor:
                  AlwaysStoppedAnimation<Color>(Colors.deepPurple[400]!),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
               Navigator.of(context).push(MaterialPageRoute(builder: (context) => const NotificationPermissionScreen()));
            },
            child: Text(
              'Next',
              style: TextStyle(color: Colors.deepPurple[400], fontSize: 16),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
           const SizedBox(height: 24),
            Text(
              'STEP 9/12', // As per other screens
              style: TextStyle(
                color: Colors.deepPurple[400],
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              "What's your current\nfitness level?",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _fitnessLevels.length,
              itemBuilder: (context, index) {
                return _buildFitnessCard(_fitnessLevels[index]);
              },
            ),
          ),
          _buildPageIndicator(),
          const SizedBox(height: 48),
        ],
      ),
    );
  }

  Widget _buildFitnessCard(Map<String, dynamic> level) {
    return Card(
      elevation: 0,
      color: Colors.deepPurple[50],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 30),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [ _buildFlames(level['flames'] as int), ],
            ),
            // Placeholder for illustration
            Container(
              height: 150,
              width: 150,
              decoration: BoxDecoration(
                color: Colors.deepPurple[100],
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.directions_run, color: Colors.white, size: 80),
            ),
            Text(
              level['title'] as String,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              level['description'] as String,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            ElevatedButton(
              onPressed: () {
                 Navigator.of(context).push(MaterialPageRoute(builder: (context) => const NotificationPermissionScreen()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple[400],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              ),
              child: const Text('Select', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildFlames(int count) {
      return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.5),
              borderRadius: BorderRadius.circular(20)
          ),
          child: Row(
              children: List.generate(3, (index) => Icon(
                  Icons.local_fire_department,
                  color: index < count ? Colors.orange : Colors.grey[300],
              )),
          ),
      );
  }

  Widget _buildPageIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_fitnessLevels.length, (index) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _currentPage == index
                ? Colors.deepPurple[400]
                : Colors.grey[300],
          ),
        );
      }),
    );
  }
}
