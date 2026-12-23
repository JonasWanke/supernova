import 'package:black_hole_flutter/black_hole_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../localization.dart';
import '../widgets/desktop_page.dart';

class const DesktopNotFoundPage(final Uri uri, {super.key})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DesktopPage.center(
      title: context.supernovaL10n.pageNotFound,
      child: _NotFoundPageContent(uri),
    );
  }
}

class const NotFoundPage(final Uri uri, {super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Scaffold(body: _NotFoundPageContent(uri));
}

class const _NotFoundPageContent(final Uri uri) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          context.supernovaL10n.pageNotFound,
          style: context.textTheme.titleLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Text(
          context.supernovaL10n.pageNotFoundMessage(uri),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
