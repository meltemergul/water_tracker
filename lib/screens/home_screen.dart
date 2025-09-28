import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Örnek veriler
  final double monthlyUsageM3 = 15.5;
  final double monthlySavingM3 = 3.9;

  // Pasta: kullanım dağılımı (örnek yüzdeler)
  List<_Slice> get distribution => const [
        _Slice('Duş', 40, Colors.blue),
        _Slice('Mutfak', 25, Colors.teal),
        _Slice('Çamaşır', 20, Colors.indigo),
        _Slice('Bahçe', 15, Colors.cyan),
      ];

  // Son 6 ay (m³) — bar chart
  List<double> get last6Months => const [12.3, 14.8, 16.2, 15.0, 13.4, 15.5];
  List<String> get last6Labels => const ['Nis', 'May', 'Haz', 'Tem', 'Ağu', 'Eyl'];

  @override
  Widget build(BuildContext context) {
    final total = distribution.fold<double>(0, (p, e) => p + e.value);
    return Scaffold(
      backgroundColor: const Color(0xFFF0FBF6),
      appBar: AppBar(
        title: const Text('Su Kullanım İstatistikleri', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Üst satır: adres satırı
          Row(
            children: const [
              Text('📍', style: TextStyle(fontSize: 22)),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'İstanbul, Türkiye',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Metrik kartları
          Row(
            children: [
              Expanded(
                child: _MetricCard(
                  title: 'Aylık Kullanım',
                  value: '${monthlyUsageM3.toStringAsFixed(1)} m³',
                  icon: Icons.water_drop,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _MetricCard(
                  title: 'Tasarruf',
                  value: '${monthlySavingM3.toStringAsFixed(1)} m³',
                  icon: Icons.eco,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Su Kullanım Dağılımı (Pie)
          _Section(
            title: 'Su Kullanım Dağılımı',
            child: AspectRatio(
              aspectRatio: 1.4,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 4,
                  centerSpaceRadius: 42,
                  sections: distribution.map((s) {
                    final pct = (s.value / total) * 100;
                    return PieChartSectionData(
                      color: s.color,
                      value: s.value,
                      radius: 64,
                      title: '${pct.toStringAsFixed(0)}%',
                      titleStyle: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            footer: Wrap(
              spacing: 12,
              runSpacing: 8,
              children: distribution
                  .map((s) => _LegendDot(label: s.label, color: s.color))
                  .toList(),
            ),
          ),
          const SizedBox(height: 20),

          // Aylık Su Kullanımı (Son 6 Ay) — Bar chart
          _Section(
            title: 'Aylık Su Kullanımı (Son 6 Ay)',
            child: AspectRatio(
              aspectRatio: 1.6,
              child: BarChart(
                BarChartData(
                  borderData: FlBorderData(show: false),
                  gridData: const FlGridData(show: true),
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: true, reservedSize: 36),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (v, meta) {
                          final i = v.toInt();
                          if (i >= 0 && i < last6Labels.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text(last6Labels[i]),
                            );
                          }
                          return const SizedBox.shrink();
                        },
                      ),
                    ),
                  ),
                  barGroups: List.generate(
                    last6Months.length,
                    (i) => BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: last6Months[i],
                          width: 16,
                          borderRadius: BorderRadius.circular(6),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Tasarruf önerileri
          _Section(
            title: 'Bu Ay İçin Tasarruf Önerileri',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _TipRow(emoji: '🚿', text: 'Duş sürenizi 2 dakika kısaltın'),
                SizedBox(height: 8),
                _TipRow(emoji: '🚰', text: 'Dişinizi fırçalarken suyu kapatın'),
                SizedBox(height: 8),
                _TipRow(emoji: '🌱', text: 'Bahçe sulamasını sabah erken saatlerde yapın'),
                SizedBox(height: 8),
                _TipRow(emoji: '🍽️', text: 'Bulaşıkları el ile değil, makinede yıkayın'),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

/* ---------- küçük yardımcı widgetlar / modeller ---------- */

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  const _MetricCard({required this.title, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, size: 32),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? footer;
  const _Section({required this.title, required this.child, this.footer});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            child,
            if (footer != null) ...[
              const SizedBox(height: 12),
              footer!,
            ],
          ],
        ),
      ),
    );
  }
}

class _Slice {
  final String label;
  final double value;
  final Color color;
  const _Slice(this.label, this.value, this.color);
}

class _LegendDot extends StatelessWidget {
  final String label;
  final Color color;
  const _LegendDot({super.key, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
      const SizedBox(width: 6),
      Text(label),
    ]);
    }
}

class _TipRow extends StatelessWidget {
  final String emoji;
  final String text;
  const _TipRow({required this.emoji, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Text(emoji, style: const TextStyle(fontSize: 20)),
      const SizedBox(width: 10),
      Expanded(child: Text(text)),
    ]);
  }
}
