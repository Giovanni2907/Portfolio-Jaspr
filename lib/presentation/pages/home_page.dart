import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../data/datasources/portfolio_local_data.dart';
import '../components/project_card.dart';
import '../sections/hero_section.dart';
import '../sections/parcours_section.dart';
import '../sections/skills_section.dart';

class HomePage extends StatelessComponent {
  const HomePage({super.key});

  @override
  Component build(BuildContext context) {
    return main_([
      const HeroSection(),
      const SkillsSection(),
      section(classes: 'content-width section-block', [
        div(classes: 'section-heading', [
          span(classes: 'eyebrow', [.text('Sélection')]),
          h2([.text('Projets récents')]),
        ]),
        div(classes: 'card-grid', [
          for (final project in PortfolioLocalData.projects.take(2)) ProjectCard(project: project),
        ]),
        a(href: '/projects', classes: 'text-link section-link', [.text('Tous les projets ↗')]),
      ]),
      const ParcoursSection(),
    ]);
  }
}
