import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

// EKRAN 2: SOHBET SAYFASI
class ChatbotScreen extends StatelessWidget {
  const ChatbotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // HATA BU BÖLÜMDEYDİ, AŞAĞIDA TAMAMEN DÜZELTİLDİ
      appBar: AppBar(
        backgroundColor: const Color(0xFF4CAF50),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text(
          "Wasser'in Dünyasına Hoşgeldin!",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildMessageBubble(
            context: context,
            text: 'Merhaba, ben Wasser! Sana nasıl yardımcı olabilirim?',
            isBot: true,
          ),
          _buildMessageBubble(
            context: context,
            text: 'Evde günlük su tüketimini azaltmak için neler yapabilirim?',
            isBot: false,
          ),
          _buildMessageBubble(
            context: context,
            text: 'İşte evde su kullanımını azaltmak için yapabileceklerin:\n'
                '1- Musluk ve duş süresini kısaltın.\nDiş fırçalarken veya bulaşıkları sabunlarken musluğu kapatın. Duş süresini birkaç dakika kısaltmak bile ciddi miktarda su tasarrufu sağlar.\n\n'
                '2- Su tasarruflu ekipman kullanın.\nPerlatörlü musluk başlıkları, düşük debili duş başlıkları ve çift kademeli rezervuar sistemli klozetler günlük tüketimi önemli ölçüde düşürür.\n\n'
                '3- Geri dönüşüm ve yeniden kullanım yapın.\nSebze yıkama suyunu çiçekleri sulamada, klima suyunu temizlikte kullanmak gibi küçük adımlarla suyu tekrar değerlendirebilirsiniz.\n\n'
                'Daha fazlası için Makaleler kısmına göz atabilirsin.',
            isBot: true,
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(
      {required BuildContext context,
      required String text,
      required bool isBot}) {
    final alignment = isBot ? Alignment.centerLeft : Alignment.centerRight;
    final color = isBot ? const Color(0xFF4CAF50) : const Color(0xFFE0F7FA);
    final textColor = isBot ? Colors.white : Colors.black87;
    final borderRadius = isBot
        ? const BorderRadius.only(
            topRight: Radius.circular(20),
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(20),
          )
        : const BorderRadius.only(
            topLeft: Radius.circular(20),
            bottomLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          );

    return Align(
      alignment: alignment,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8.0),
        padding: const EdgeInsets.all(16.0),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: borderRadius,
        ),
        child: Text(
          text,
          style: TextStyle(
            color: textColor,
            fontSize: 16,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}
