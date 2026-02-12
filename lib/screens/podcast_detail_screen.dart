import 'package:flutter/material.dart';

class PodcastDetailScreen extends StatelessWidget {
  const PodcastDetailScreen({super.key});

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
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'WELLNESS',
                style: TextStyle(
                  color: Colors.deepPurple,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Sleep With Me\nBedtime Stories',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              _buildAuthorInfo(),
              const SizedBox(height: 24),
              _buildIllustration(),
              const SizedBox(height: 16),
              const Text(
                'Train your mind for a happier, healthier life by learning the fundamentals of meditation and mindfulness.',
                style: TextStyle(color: Colors.black54, fontSize: 16, height: 1.5),
              ),
              const SizedBox(height: 24),
              _buildOfflineDownload(),
              const SizedBox(height: 24),
              _buildSessionsList(),
              const SizedBox(height: 24),
              _buildRateAndReview(),
              const SizedBox(height: 24),
              _buildReviewsList(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAuthorInfo() {
    return Row(
      children: [
        const CircleAvatar(
          radius: 20,
          // Placeholder for author image
          backgroundColor: Colors.grey,
        ),
        const SizedBox(width: 12),
        const Text('by Joseph Fink', style: TextStyle(fontWeight: FontWeight.w500)),
        const Spacer(),
        ElevatedButton(
          onPressed: () {},
          child: const Text('Follow', style: TextStyle(color: Colors.white)),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple[300],
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ],
    );
  }

  Widget _buildIllustration() {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: Colors.deepPurple[100],
        borderRadius: BorderRadius.circular(24),
      ),
      // Placeholder for illustration
      child: const Center(
        child: Icon(Icons.music_note, size: 80, color: Colors.white),
      ),
    );
  }

  Widget _buildOfflineDownload() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Offline download', style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 4),
              Text('100 mb', style: TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          const Spacer(),
          Switch(
            value: true,
            onChanged: (value) {},
            activeColor: Colors.deepPurple[400],
          ),
        ],
      ),
    );
  }

  Widget _buildSessionsList() {
    final sessions = [
      {'title': 'Train Whistle At Night', 'duration': '15 mins • Free', 'locked': false},
      {'title': 'The Twilight Zone', 'duration': '30 mins • Free', 'locked': false},
      {'title': 'Train Whistle At Night', 'duration': 'Locked', 'locked': true},
      {'title': 'The Twilight Zone', 'duration': 'Locked', 'locked': true},
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('4 Sessions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: sessions.length,
          separatorBuilder: (context, index) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final session = sessions[index];
            return Row(
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: session['locked'] as bool ? Colors.grey[300] : Colors.deepPurple[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    session['locked'] as bool ? Icons.lock_outline : Icons.play_arrow,
                    color: session['locked'] as bool ? Colors.grey[600] : Colors.deepPurple[400],
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(session['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(session['duration'] as String, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildRateAndReview() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.deepPurple[50],
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          const Text('Rate & review', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Share your experience to help others', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) => Icon(
              index < 3 ? Icons.star : Icons.star_border,
              color: Colors.deepPurple[400],
              size: 32,
            )),
          ),
        ],
      ),
    );
  }

    Widget _buildReviewsList() {
    final reviews = [
      {
        'name': 'Marie Smith',
        'avatar': '', // Placeholder
        'rating': 5.0,
        'time': '1 mo ago',
        'comment': 'I try other meditation podcasts and always come back to this. Beautifully arranged and spoken. It got me there.',
      },
      {
        'name': 'Jack Snow',
        'avatar': '', // Placeholder
        'rating': 5.0,
        'time': '1 mo ago',
        'comment': 'I use this most every morning to get me moving with whatever may be on my mind that needs attention.',
      }
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.star, color: Colors.amber, size: 28),
            SizedBox(width: 8),
            Text('4.7', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(width: 8),
            Text('(28 Reviews)', style: TextStyle(color: Colors.grey)),
          ],
        ),
        const SizedBox(height: 24),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: reviews.length,
          separatorBuilder: (context, index) => const Divider(height: 32),
          itemBuilder: (context, index) {
            final review = reviews[index];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const CircleAvatar(radius: 20, backgroundColor: Colors.grey),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(review['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
                        Text(review['time'] as String, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple[100],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.star, color: Colors.deepPurple[400], size: 16),
                          const SizedBox(width: 4),
                          Text('${review['rating']}', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple[400])),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(review['comment'] as String, style: const TextStyle(color: Colors.black54, height: 1.4)),
              ],
            );
          },
        )
      ],
    );
  }
}
