import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class Background3d extends StatelessComponent {
  const Background3d({super.key});

  @override
  Component build(BuildContext context) {
    return div(
      classes: 'bg-3d-layer',
      attributes: {'aria-hidden': 'true'},
      [
        div(classes: 'bg-3d-scene', [
          div(classes: 'bg-3d-scroll-shift', [
            div(classes: 'bg-3d-glow', []),
            div(classes: 'bg-3d-orbit bg-3d-orbit-a', []),
            div(classes: 'bg-3d-orbit bg-3d-orbit-b', []),
            div(classes: 'bg-3d-orbit bg-3d-orbit-c', []),
            div(classes: 'bg-3d-core', []),
          ]),
        ]),
      ],
    );
  }
}
