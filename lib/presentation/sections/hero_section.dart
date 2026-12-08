import 'package:giovanni_marcelo_portfolio/presentation/sections/experience_stats.dart';
import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../core/constants/app_links.dart';
import '../components/hero_floating_badge.dart';

class HeroSection extends StatelessComponent {
  const HeroSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'accueil', classes: 'hero-section content-width', [
      div(classes: 'hero-copy', [
        span(classes: 'eyebrow', [.text('Portfolio · Développement')]),
        h1([
          .text('Bonjour, je suis '),
          span(classes: 'accent-text', [.text('Giovanni.')]),
        ]),
        p(classes: 'hero-description', [
          .text('Je conçois des expériences numériques soignées, du mobile au web.'),
        ]),
        div(classes: 'hero-actions', [
          a(
            href: AppLinks.cv,
            classes: 'button button-primary',
            attributes: {'download': 'cv_giovanni.pdf'},
            [.text('Télécharger mon CV')],
          ),
          a(href: '/projects', classes: 'button button-quiet', [.text('Découvrir mes projets ↗')]),
        ]),
      ]),
       div(classes: 'hero-visual', [
        div(classes: 'portrait-wrap', [
          div(classes: 'portrait-halo', []),
          const HeroFloatingBadge(label: 'Développeur Mobile · Flutter', alignment: 'left'),
          const HeroFloatingBadge(label: 'Développeur Web · React|Jaspr', alignment: 'right'),
          const HeroFloatingBadge(label: 'Développeur Web|Mobile · Fullstack', alignment: 'bottom-right'),
        ]),
        const ExperienceStats(),
      ]),
    ]);
  }
}
