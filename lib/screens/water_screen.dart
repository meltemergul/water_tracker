// lib/screens/water_screen.dart

import 'package:flutter/material.dart';
import 'package:water_tracker/theme/app_colors.dart'; // Renk paletimizi import ediyoruz
import '../data/water_data_model.dart';

class WaterScreen extends StatelessWidget {
  // Bu ekran artık dışarıdan bir veri alacak
  final WaterConsumptionData userData;

  const WaterScreen({Key? key, required this.userData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Sürdürülebilir su tüketimi için genel bir hedef belirleyelim (örnek: 140L)
    const double sustainableGoal = 140.0;

    return Scaffold(
      // backgroundColor'ı sildik çünkü artık main.dart'taki temadan otomatik olarak geliyor.
      appBar: AppBar(
        // backgroundColor, foregroundColor gibi özellikleri sildik.
        // Artık hepsi main.dart'taki appBarTheme'den geliyor.
        automaticallyImplyLeading: false,
        title: const Text('Su Tüketimi'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Şehir Ortalamasına Göre Karşılaştırma Bölümü
            _buildComparisonSection(
              context, // context'i metoda yolluyoruz
              title: '${userData.city} Ortalaması',
              userValue: userData.consumption,
              goalValue: userData.cityAverage,
            ),
            const SizedBox(height: 30),

            // 2. Kişi Başı Tüketim Kartı
            Text(
              "Günlük Tüketim Detayları",
              // Stili direkt olarak main.dart'taki temadan alıyoruz
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 22),
            ),
            const SizedBox(height: 15),
            _buildConsumptionCard(context),
            const SizedBox(height: 30),

            // 3. Karşılaştırma Grafiği
            _buildComparisonChart(context, sustainableGoal),
            const SizedBox(height: 40),

            // 4. İpuçları Bölümü
            Text(
              "Bilinçli Su Kullanımı İçin İpuçları",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 22),
            ),
            const SizedBox(height: 15),
            _buildTipCard(
              icon: Icons.local_drink_outlined,
              title: "Yeniden Kullanılabilir Şişe Taşı",
              subtitle: "Plastik atığı azaltmak için yeniden kullanılabilir su şişesi kullan.",
            ),
            const SizedBox(height: 15),
            _buildTipCard(
              icon: Icons.shower_outlined,
              title: "Evde Su Tasarrufu Yap",
              subtitle: "Bulaşık yıkarken veya duş alırken su kullanımına dikkat et.",
            ),
          ],
        ),
      ),
    );
  }

  // --- Yardımcı Metotlar (Tema Renkleriyle Güncellendi) ---

  Widget _buildComparisonSection(BuildContext context, {required String title, required int userValue, required int goalValue}) {
    double progress = userValue / goalValue;
    if (progress > 1.0) progress = 1.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: Theme.of(context).textTheme.bodyMedium),
            Text(
              '${userValue}L / ${goalValue}L',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 10),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: AppColors.primary.withOpacity(0.2), // Ana rengin soluk hali
          color: userValue > goalValue ? AppColors.errorRed : AppColors.primary, // Temadan gelen renkler
          minHeight: 10,
        ),
      ],
    );
  }

  Widget _buildConsumptionCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          color: AppColors.white, // Kart rengi olarak beyaz
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 2,
              blurRadius: 10,
            )
          ]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Kişi Başı Tüketim', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 10),
          Text(
            '${userData.consumption} Litre',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: AppColors.navyBlue, // Ana metin rengi
            ),
          ),
          const SizedBox(height: 5),
          Text('günlük ortalama', style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }

  Widget _buildComparisonChart(BuildContext context, double sustainableGoal) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Tüketim Karşılaştırması",
          style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 18),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // Renkleri AppColors dosyamızdan alıyoruz
            _buildChartBar("Sizin", userData.consumption.toDouble(), AppColors.primary),
            _buildChartBar("Şehir Ort.", userData.cityAverage.toDouble(), AppColors.accentOrange),
            _buildChartBar("Hedef", sustainableGoal, AppColors.successGreen),
          ],
        ),
      ],
    );
  }

  Widget _buildChartBar(String label, double value, Color color) {
    final double maxHeight = 200;
    double barHeight = (value / maxHeight) * 120;
    if (barHeight > 120) barHeight = 120;
    if (barHeight < 10) barHeight = 10;

    return Column(
      children: [
        Container(
          height: barHeight,
          width: 50,
          decoration: BoxDecoration(
            color: color,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: AppColors.secondaryText, fontWeight: FontWeight.bold)),
        Text('${value.toInt()}L', style: const TextStyle(fontSize: 12, color: AppColors.secondaryText)),
      ],
    );
  }

  Widget _buildTipCard({required IconData icon, required String title, required String subtitle}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.iceBlue.withOpacity(0.7), // Buz mavisi
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 30), // Ana renk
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
                    color: AppColors.navyBlue, // Lacivert metin
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppColors.secondaryText, // İkincil metin rengi
                    fontSize: 14,
                    height: 1.4,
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