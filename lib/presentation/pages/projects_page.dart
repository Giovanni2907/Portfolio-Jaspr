import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../data/datasources/portfolio_local_data.dart';
import '../components/project_card.dart';

class ProjectsPage extends StatelessComponent {
  const ProjectsPage({super.key});

  @override
  Component build(BuildContext context) {
    return main_(classes: 'content-width page-content', [
      div(classes: 'section-heading', [
        span(classes: 'eyebrow', [.text('Quelques réalisations')]),
        h1([.text('Projets')]),
        p([.text('Des idées concrétisées en expériences web et mobiles.')]),
      ]),
      div(classes: 'card-grid', [
        for (final project in PortfolioLocalData.projects) ProjectCard(project: project),
      ]),
    ]);
  }
}
