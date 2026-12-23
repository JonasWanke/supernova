import 'package:material_ui/material_ui.dart';

class const SupernovaDivider({
  super.key,
  final double size = 48,
  final Axis axis = Axis.horizontal,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return switch (axis) {
      Axis.horizontal => Divider(height: size),
      Axis.vertical => VerticalDivider(width: size),
    };
  }
}
