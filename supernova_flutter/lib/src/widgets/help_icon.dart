import 'package:material_ui/material_ui.dart';

class const HelpIcon({super.key, required final String tooltip})
    extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Tooltip(message: tooltip, child: const Icon(Icons.help_outlined));
  }
}
