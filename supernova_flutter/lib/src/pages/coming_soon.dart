import 'package:material_ui/material_ui.dart';

import '../localization.dart';

class const ComingSoonPage({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.alarm_outlined, size: 96),
          const SizedBox(height: 16),
          Text(context.supernovaL10n.comingSoonPage),
        ],
      ),
    );
  }
}
