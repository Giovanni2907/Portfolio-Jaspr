import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../data/datasources/portfolio_local_data.dart';

class SkillsSection extends StatelessComponent {
  const SkillsSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'competences', classes: 'content-width section-block', [
        div(classes: 'section-heading', [
          span(classes: 'eyebrow', [.text('Boîte à outils')]),
          h2([.text('Compétences')]),
        ]),
        div(classes: 'skills-grid', [
          for (final group in PortfolioLocalData.skillGroups)
            article(classes: 'skill-group', [
              h3([.text(group.category)]),
              ul(classes: 'tag-list', [
                for (final skill in group.skills) li(classes: 'tag', [.text(skill)]),
              ]),
            ]),
        ]),
    ]);
  }
}
