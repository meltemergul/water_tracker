import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticlesPage extends StatefulWidget {
  static const route = '/articles';
  const ArticlesPage({super.key});

  @override
  State<ArticlesPage> createState() => _ArticlesPageState();
}

class _ArticlesPageState extends State<ArticlesPage> {
  final TextEditingController _searchCtrl = TextEditingController();
  String _selectedTag = 'Hepsi';

  final List<Article> _all = [
    Article(
      title: 'Evlerde Bilinçli Su Tüketimi: Basit Alışkanlıklar',
      summary:
          'Diş fırçalarken musluğu kapatma, kısa duş, tam dolu makine çalıştırma gibi pratik uygulamalarla aylık tüketimi %10+ azaltmak mümkün.',
      source: 'TEMA Vakfı (rehber)',
      url: Uri.parse('https://www.tema.org.tr/'), // örnek kaynak
      tag: 'Ev İçi',
      minutes: 4,
      date: '2024',
    ),
    Article(
      title: 'Su Ayakizi Nedir? Bireysel ve Toplumsal Etki',
      summary:
          'Su ayakizi; doğrudan ve dolaylı tüketimleri kapsar. Gıdadan giyime, enerjiye kadar geniş bir alanda görünmeyen su tüketimi vardır.',
      source: 'WWF Türkiye',
      url: Uri.parse('https://www.wwf.org.tr/'),
      tag: 'Genel',
      minutes: 6,
      date: '2023',
    ),
    Article(
      title: 'Kentsel Su Yönetimi ve Akıllı Sayaçlar',
      summary:
          'Akıllı sayaçlar ve sensörler sızıntıları erken tespit ederek kayıp-kaçak oranını düşürür. Belediyeler için veriye dayalı karar desteği.',
      source: 'Belediye Uygulamaları',
      url: Uri.parse('https://www.iski.gov.tr/'),
      tag: 'Kamu',
      minutes: 5,
      date: '2022',
    ),
    Article(
      title: 'Tarımda Verimli Sulama: Damla ve Yağmurlama',
      summary:
          'Damla sulama ile %30-60 su tasarrufu; zamanlama ve buharlaşma kayıplarını azaltma ile verimlilik artışı sağlanabilir.',
      source: 'FAO (özet)',
      url: Uri.parse('https://www.fao.org/'),
      tag: 'Tarım',
      minutes: 7,
      date: '2024',
    ),
    Article(
      title: 'Endüstride Su Geri Kazanımı ve Döngüsellik',
      summary:
          'Isı değiştirici optimizasyonu, kapalı devre sistemler ve atıksu geri kazanımı ile su/enerji maliyetlerinde çift yönlü kazanç.',
      source: 'ISO 14046 (kavramlar)',
      url: Uri.parse('https://www.iso.org/'),
      tag: 'Endüstri',
      minutes: 8,
      date: '2021',
    ),
  ];

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tags = const ['Hepsi', 'Ev İçi', 'Genel', 'Kamu', 'Tarım', 'Endüstri'];

    final query = _searchCtrl.text.trim().toLowerCase();
    final filtered = _all.where((a) {
      final okByTag = _selectedTag == 'Hepsi' || a.tag == _selectedTag;
      final okByQuery = query.isEmpty ||
          a.title.toLowerCase().contains(query) ||
          a.summary.toLowerCase().contains(query) ||
          a.source.toLowerCase().contains(query);
      return okByTag && okByQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF0FBF6),
        title: const Text('Makaleler'),
      ),
      body: Column(
   
        children: [
          // Arama & Filtre
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchCtrl,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: 'Ara...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                DropdownButton<String>(
                  value: _selectedTag,
                  items: tags
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedTag = v ?? 'Hepsi'),
                ),
              ],
            ),
          ),
          const Divider(height: 0),
          // Liste
          Expanded(
            child: filtered.isEmpty
                ? const _EmptyState()
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (ctx, i) => _ArticleCard(article: filtered[i]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Sonuç bulunamadı. Arama terimini veya filtreyi değiştirin.'),
    );
  }
}

class _ArticleCard extends StatelessWidget {
  final Article article;
  const _ArticleCard({super.key, required this.article});

  Future<void> _open() async {
    if (!await launchUrl(article.url, mode: LaunchMode.externalApplication)) {
      throw 'Bağlantı açılamadı: ${article.url}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 2,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: _open,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // sol ikon
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.article_outlined, size: 26),
              ),
              const SizedBox(width: 12),
              // metinler
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(article.title,
                            style: const TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 16)),
                        _TagChip(text: article.tag),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      article.summary,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(height: 1.3),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.schedule, size: 16),
                        const SizedBox(width: 4),
                        Text('${article.minutes} dk'),
                        const SizedBox(width: 12),
                        const Icon(Icons.calendar_today, size: 16),
                        const SizedBox(width: 4),
                        Text(article.date),
                        const SizedBox(width: 12),
                        const Icon(Icons.public, size: 16),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            article.source,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.open_in_new, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final String text;
  const _TagChip({required this.text});
  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(text),
      padding: const EdgeInsets.symmetric(horizontal: 6),
      visualDensity: VisualDensity.compact,
    );
  }
}

class Article {
  final String title;
  final String summary;
  final String source;
  final Uri url;
  final String tag;
  final int minutes;
  final String date;

  const Article({
    required this.title,
    required this.summary,
    required this.source,
    required this.url,
    required this.tag,
    required this.minutes,
    required this.date,
  });
}
