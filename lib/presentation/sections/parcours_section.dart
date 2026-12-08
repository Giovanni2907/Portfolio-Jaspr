import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../data/datasources/portfolio_local_data.dart';

class ParcoursSection extends StatelessComponent {
  const ParcoursSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'parcours', classes: 'content-width section-block', [
        div(classes: 'section-heading', [
          span(classes: 'eyebrow', [.text('Expérience')]),
          h2([.text('Mon parcours')]),
        ]),
        div(classes: 'timeline', [
          for (final item in PortfolioLocalData.experience)
            article(classes: 'timeline-item', [
              span(classes: 'timeline-period', [.text(item.period)]),
              div([
                h3([.text(item.role)]),
                p(classes: 'muted', [.text(item.organization)]),
                p([.text(item.description)]),
              ]),
            ]),
        ]),
    ]);
  }
}
