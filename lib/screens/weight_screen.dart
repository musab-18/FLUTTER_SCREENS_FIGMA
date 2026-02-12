import 'package:flutter/material.dart';
import 'package:assignment_1/screens/success_screen.dart';

class WeightScreen extends StatefulWidget {
  const WeightScreen({super.key});

  @override
  State<WeightScreen> createState() => _WeightScreenState();
}

enum WeightUnit { lbs, kg }

class _WeightScreenState extends State<WeightScreen> {
  WeightUnit _selectedUnit = WeightUnit.lbs;
  double _currentWeight = 120.0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: _currentWeight.toInt(),
      viewportFraction: 0.2, // Adjust for visibility of surrounding numbers
    );
    
    _pageController.addListener(() {
        if(_pageController.page != null) {
             setState(() {
                _currentWeight = _pageController.page!;
            });
        }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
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
              value: 11 / 12, // As per image - step can be adjusted
              backgroundColor: Colors.grey[300],
              valueColor:
                  AlwaysStoppedAnimation<Color>(Colors.deepPurple[400]!),
            ),
          ),
        ),
         actions: [
          TextButton(
            onPressed: () {
               Navigator.of(context).push(MaterialPageRoute(builder: (context) => const SuccessScreen()));
            },
            child: Text(
              'Next',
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
            const Spacer(flex: 1),
             // Illustration
            Container(
              height: 150,
              child: Center(
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.deepPurple[50],
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.inventory_2_outlined, color: Colors.deepPurple[400], size: 60),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'STEP 11/12',
              style: TextStyle(
                color: Colors.deepPurple[400],
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              "What is your weight?",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            _buildUnitToggle(),
            const Spacer(flex: 2),
            _buildWeightRuler(),
            const Spacer(flex: 2),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                   Navigator.of(context).push(MaterialPageRoute(builder: (context) => const SuccessScreen()));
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

  Widget _buildUnitToggle() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: () => setState(() => _selectedUnit = WeightUnit.lbs),
          style: ElevatedButton.styleFrom(
            backgroundColor:
                _selectedUnit == WeightUnit.lbs ? Colors.deepPurple[400] : Colors.grey[200],
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: Text('lbs', style: TextStyle(color: _selectedUnit == WeightUnit.lbs ? Colors.white : Colors.black)),
        ),
        const SizedBox(width: 16),
        ElevatedButton(
          onPressed: () => setState(() => _selectedUnit = WeightUnit.kg),
          style: ElevatedButton.styleFrom(
            backgroundColor:
                _selectedUnit == WeightUnit.kg ? Colors.deepPurple[400] : Colors.grey[200],
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: Text('kg', style: TextStyle(color: _selectedUnit == WeightUnit.kg ? Colors.white : Colors.black)),
        ),
      ],
    );
  }

  Widget _buildWeightRuler() {
    int maxWeight = _selectedUnit == WeightUnit.lbs ? 300 : 150;
    return Column(
      children: [
        RichText(
          text: TextSpan(
            style: DefaultTextStyle.of(context).style,
            children: <TextSpan>[
              TextSpan(
                text: '${_currentWeight.round()}',
                style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),
              TextSpan(
                text: _selectedUnit == WeightUnit.lbs ? ' lbs' : ' kg',
                style: const TextStyle(fontSize: 20, color: Colors.grey, fontWeight: FontWeight.normal),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              height: 80, // Height for the ruler
              child: PageView.builder(
                controller: _pageController,
                itemCount: maxWeight + 50, // Some buffer
                itemBuilder: (context, index) {
                  return _buildRulerTick(index);
                },
              ),
            ),
             Positioned(
              bottom: 20,
              child: Icon(Icons.arrow_drop_up, color: Colors.deepPurple[400], size: 30),
            )
          ],
        ),
      ],
    );
  }

  Widget _buildRulerTick(int index) {
    bool isMajorTick = index % 10 == 0;
    bool isHalfTick = index % 5 == 0;
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 2,
          height: isMajorTick ? 30 : isHalfTick ? 20 : 15,
          color: Colors.grey[400],
        ),
        const SizedBox(height: 4),
        if (isMajorTick)
          Text(
            '$index',
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
      ],
    );
  }
}
