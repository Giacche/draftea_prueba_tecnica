import 'package:material_ui/material_ui.dart';

/// Centers [child] and lets it scroll when the available height is too small,
/// e.g. a message view in a landscape phone.
class CenteredScroll extends StatelessWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(child: child),
        ),
      ),
    );
  }
}
