import 'package:flutter/material.dart';

import '../../widgets/app_card.dart';
import '../../widgets/party_background.dart';

class HowToPlayScreen extends StatelessWidget {
  const HowToPlayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isSmallPhone = width < 360;

    return Scaffold(
      appBar: AppBar(title: const Text('كيف تلعب')),
      body: PartyBackground(
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.all(isSmallPhone ? 12 : 16),
            children: [
              AppCard(
                padding: EdgeInsets.all(isSmallPhone ? 14 : 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'طريقة اللعب',
                      style: TextStyle(fontSize: isSmallPhone ? 24 : 28, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 14),
                    _step('1) اختر عدد اللاعبين ونوع المحتوى والتصنيف.'),
                    _step('2) مرر الهاتف، وكل لاعب يكشف دوره بسرية.'),
                    _step('3) المحتال يرى فقط: أنت المحتال.'),
                    _step('4) ابدأ النقاش مع المؤقت.'),
                    _step('5) بعد النقاش، صوّتوا ثم اعرضوا النتيجة.'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _step(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(text, style: const TextStyle(fontSize: 18, height: 1.4)),
    );
  }
}
