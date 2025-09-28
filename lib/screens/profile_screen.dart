import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. Genel Ekran Yapısı
      backgroundColor: const Color(0xFFF0FBF6), // Arka plan rengi
      appBar: AppBar(
        title: const Text(
          'Profile',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black),
          onPressed: () {
            // Menü butonu işlevselliği buraya eklenebilir
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 2. Kullanıcı Bilgileri Bölümü
              const CircleAvatar(
                radius: 50,
                // Daha iyi bir örnek resim URL'si
                backgroundImage: NetworkImage('https://images.unsplash.com/photo-1570295999919-56ceb5ecca61?auto=format&fit=crop&w=880'),
                backgroundColor: Colors.white,
              ),
              const SizedBox(height: 15),
              const Text(
                'Sophia Carter',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                '@sophia.carter',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Joined 2025',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[500],
                ),
              ),
              const SizedBox(height: 30),

              // 3. İstatistiksel Veriler Bölümü
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatItem('120', 'Mindful Days'),
                  _buildStatItem('85', 'Meditations'),
                  _buildStatItem('42', 'Sustainable Actions'),
                ],
              ),
              const SizedBox(height: 40),

              // 4. "Insights" (İçgörüler) Bölümü
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Insights',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              _buildInsightCard(
                'Environmental Impact',
                'You\'ve reduced your carbon footprint by 15% this month.',
              ),
              const SizedBox(height: 15),
              _buildInsightCard(
                'Mindfulness Practice',
                'You\'ve practiced mindfulness for an average of 20 minutes daily.',
              ),
              const SizedBox(height: 15),
              _buildInsightCard(
                'Community Engagement',
                'You\'ve connected with 5 new like-minded individuals.',
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Yardımcı Metot: İstatistik kutucuklarını oluşturur
  Widget _buildStatItem(String count, String label) {
    return Column(
      children: [
        Text(
          count,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  // Yardımcı Metot: "Insights" kartlarını oluşturur
  Widget _buildInsightCard(String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
          )
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.teal[300],
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}