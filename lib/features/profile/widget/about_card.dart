import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../core/style/repo.dart';

class AboutCard extends StatelessWidget {
  const AboutCard();
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 22 ,horizontal: 10),
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: StyleRepo.accent.withOpacity(0.16),
                borderRadius: BorderRadius.circular(12),
              ),
              child:  Icon(Icons.info, size: 18, color: StyleRepo.accent),
            ),
            Expanded(
              child: Padding(
                padding:  EdgeInsets.symmetric(vertical: 22,horizontal: 2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'عن التطبيق',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Smart Grid — تطبيق ذكي لمراقبة استهلاك الكهرباء لحظياً، مع تنبيهات وتحليلات مفصّلة وتقدير الفاتورة بالليرة السورية.',
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.6,
                        color: StyleRepo.grey,
                      ),
                    ),
                    Gap(8),
                    Text(
                      'الإصدار 1.0.0 (وضع المحاكاة)',
                      style: TextStyle(fontSize: 12, color: StyleRepo.grey),
                    ),
                    Gap(4),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
