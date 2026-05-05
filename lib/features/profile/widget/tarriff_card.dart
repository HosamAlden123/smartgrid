

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../core/assets/assets.gen.dart';
import '../../../core/style/repo.dart';
import 'icon_badge.dart';
import 'num_filld.dart';
import 'save_button.dart';

class TariffCard extends StatelessWidget {
  const TariffCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                 IconBadge(icon: Assets.icons.wallet.svg(),),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:  [
                      Text('سعر الكيلوواط ساعة',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(height: 2),
                      Text('يختلف بين المولّدات ومزوّدي الخدمة — حدّده ليطابق فاتورتك',
                          style: TextStyle(
                              fontSize: 12, color: StyleRepo.grey)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Expanded(
                  child: NumField(suffix: 'ل.س / ك.و.س', initial: '800'),
                ),
                const SizedBox(width: 8),
                SaveBtn(),
              ],
            ),
            const SizedBox(height: 12),
            RichText(
              textDirection: TextDirection.rtl,
              text: const TextSpan(
                style: TextStyle(fontSize: 12, color: StyleRepo.grey),
                children: [
                  TextSpan(text: 'السعر الحالي: '),
                  TextSpan(
                      text: '800',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: StyleRepo.black)),
                  TextSpan(text: ' ل.س لكل ك.و.س'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
