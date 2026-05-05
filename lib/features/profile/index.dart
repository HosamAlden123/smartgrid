
import 'package:SmartGrid/features/profile/widget/about_card.dart';
import 'package:SmartGrid/features/profile/widget/apperance_card.dart';
import 'package:SmartGrid/features/profile/widget/limet_card.dart';
import 'package:SmartGrid/features/profile/widget/notificationscard.dart';

import 'package:SmartGrid/features/profile/widget/tarriff_card.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../core/assets/assets.gen.dart';


class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      bottom: true,
      top: true,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0,horizontal: 10),
                child: SizedBox(
                  width: 42,
                  height: 42,
                  child: Assets.image.logo1.image(),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Smart Grid",
                    style: theme.textTheme.bodyLarge,
                  ),
                  Gap(2),
                  Text(
                    "شبكة ذكية للطاقة",
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ],
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              AppearanceCard(),
              Gap(12),
              TariffCard(),
              Gap(12),
              LimitCard(),
             Gap(12),
              NotificationsCard(),
              Gap(12),
              AboutCard(),
            ],
          ),
        ),
      ),
    );
  }
}

