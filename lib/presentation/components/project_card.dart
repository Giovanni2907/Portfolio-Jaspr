import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../domain/entities/project.dart';

class ProjectCard extends StatelessComponent {
  const ProjectCard({required this.project, super.key});

  final Project project;

  @override
  Component build(BuildContext context) {
    return article(classes: 'project-card', [
      div(classes: 'card-topline', [
        span(classes: 'eyebrow', [.text('Projet')]),
        if (project.url != null)
          a(
            href: project.url!,
            target: Target.blank,
            attributes: {'rel': 'noreferrer'},
            classes: 'text-link',
            [.text('Voir le projet ↗')],
          ),
      ]),
      h3([.text(project.name)]),
      p([.text(project.description)]),
      ul(classes: 'tag-list', [
        for (final technology in project.technologies)
          li(classes: 'tag', [.text(technology)]),
      ]),
    ]);
  }
}
