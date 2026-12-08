import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../core/constants/app_links.dart';

class SiteFooter extends StatelessComponent {
  const SiteFooter({super.key});

  @override
  Component build(BuildContext context) {
    return footer(classes: 'site-footer', [
      span([.text('© Giovanni Marcelo')]),
      a(href: 'mailto:${AppLinks.email}', classes: 'text-link', [.text('Écrire un message ↗')]),
    ]);
  }
}
