import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:assignment_1/screens/mobile_number_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              // Logo
              // Placeholder for the logo
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.deepPurple[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                    child: Icon(Icons.fitness_center,
                        color: Colors.deepPurple[400])),
              ),
              const Spacer(flex: 2),
              const Text(
                'Welcome to',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontFamily: 'Roboto',
                  ),
                  children: [
                    TextSpan(
                      text: 'Momotaro',
                      style: TextStyle(color: Colors.deepPurple[400]),
                    ),
                    const TextSpan(text: ' UI Kit'),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'The best UI Kit for your next\nhealth and fitness project!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 16,
                ),
              ),
              const Spacer(flex: 1),
              // Illustration
              Container(
                height: 250,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Central figure
                    Icon(Icons.self_improvement, size: 150, color: Colors.deepPurple[200]),
                    // Surrounding icons
                    Positioned(
                      top: 20,
                      left: 40,
                      child: Icon(Icons.timer, size: 30, color: Colors.grey[600]),
                    ),
                    Positioned(
                      top: 20,
                      right: 40,
                      child: Icon(Icons.apple, size: 30, color: Colors.grey[600]),
                    ),
                    Positioned(
                      bottom: 20,
                      left: 40,
                      child: Icon(Icons.monitor_heart, size: 30, color: Colors.grey[600]),
                    ),
                    Positioned(
                      bottom: 20,
                      right: 40,
                      child: Icon(Icons.fitness_center, size: 30, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),

              const Spacer(flex: 3),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (context) => const MobileNumberScreen()));
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.deepPurple[400],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Get Started',
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                    fontFamily: 'Roboto',
                  ),
                  children: [
                    const TextSpan(text: 'Already have account? '),
                    TextSpan(
                      text: 'Sign in',
                      style: TextStyle(
                        color: Colors.deepPurple[400],
                        fontWeight: FontWeight.bold,
                      ),
                      recognizer: TapGestureRecognizer()..onTap = () {},
                    ),
                  ],
                ),
              ),
              const Spacer(flex: 1),
            ],
          ),
        ),
      ),
    );
  }
}
