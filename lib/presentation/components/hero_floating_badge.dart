import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class HeroFloatingBadge extends StatelessComponent {
  const HeroFloatingBadge({required this.label, required this.alignment, super.key});

  final String label;
  final String alignment;

  @override
  Component build(BuildContext context) {
    return span(classes: 'floating-badge badge-$alignment', [.text(label)]);
  }
}
