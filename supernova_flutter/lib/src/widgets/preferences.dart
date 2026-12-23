import 'package:material_ui/material_ui.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';

class const SwitchPreferenceTile(
  final Preference<bool> preference, {
  super.key,
  final bool isEnabled = true,
  required final String title,
  final Widget? description,
  final ValueChanged<bool>? onChanged,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PreferenceBuilder(
      preference: preference,
      builder: (context, value) => SwitchListTile(
        value: value,
        onChanged: isEnabled
            ? (value) async {
                await preference.setValue(value);
                onChanged?.call(value);
              }
            : null,
        title: Text(title),
        subtitle: description,
      ),
    );
  }
}
