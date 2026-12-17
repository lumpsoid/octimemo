import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:octimemo/l10n/l10n.dart';
import 'package:octimemo/notes_overview/widgets/how_it_works.dart';
import 'package:octimemo/settings/models/models.dart';

/// The introduction an empty list shows, reachable once notes exist.
class HowItWorksPage extends StatelessWidget {
  const HowItWorksPage({required this.settings, super.key});

  final ValueListenable<Settings> settings;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.howItWorksTitle)),
      body: SafeArea(
        child: ValueListenableBuilder<Settings>(
          valueListenable: settings,
          builder: (context, settings, _) => HowItWorks(settings: settings),
        ),
      ),
    );
  }
}
