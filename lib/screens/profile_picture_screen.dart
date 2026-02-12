import 'package:flutter/material.dart';
import 'package:assignment_1/screens/interests_screen.dart';

class ProfilePictureScreen extends StatefulWidget {
  const ProfilePictureScreen({super.key});

  @override
  State<ProfilePictureScreen> createState() => _ProfilePictureScreenState();
}

class _ProfilePictureScreenState extends State<ProfilePictureScreen> {
  final List<String> _emojis = ['🐵', '👻', '🐱', '🐶', '🦁', '🦄'];
  int _selectedIndex = 1;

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
              value: 5 / 12,
              backgroundColor: Colors.grey[300],
              valueColor:
                  AlwaysStoppedAnimation<Color>(Colors.deepPurple[400]!),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
               Navigator.of(context).push(MaterialPageRoute(builder: (context) => const InterestsScreen()));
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
              'STEP 5/12',
              style: TextStyle(
                color: Colors.deepPurple[400],
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              "Profile Picture",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            _buildEmojiSelector(),
            const Spacer(),
            const Text(
              "You can select photo from one of\nthis emoji or add your own photo\nas profile picture",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54, fontSize: 16),
            ),
            const SizedBox(height: 24),
            TextButton(
              onPressed: () {},
              child: Text(
                'Add Custom Photo',
                style: TextStyle(
                  color: Colors.deepPurple[400],
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            const Spacer(flex: 2),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                   Navigator.of(context).push(MaterialPageRoute(builder: (context) => const InterestsScreen()));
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

  Widget _buildEmojiSelector() {
    return Column(
      children: [
        Icon(Icons.arrow_drop_up, color: Colors.deepPurple[300]),
        const SizedBox(height: 8),
        SizedBox(
          height: 100,
          child: PageView.builder(
            controller: PageController(viewportFraction: 0.3, initialPage: _selectedIndex),
            itemCount: _emojis.length,
            onPageChanged: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            itemBuilder: (context, index) {
              final isSelected = index == _selectedIndex;
              final size = isSelected ? 80.0 : 60.0;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: size,
                height: size,
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.deepPurple[100] : Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: isSelected ? null : Border.all(color: Colors.grey[300]!)
                ),
                child: Center(
                  child: Text(
                    _emojis[index],
                    style: const TextStyle(fontSize: 40),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Icon(Icons.arrow_drop_down, color: Colors.deepPurple[300]),
      ],
    );
  }
}
