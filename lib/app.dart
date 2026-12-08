import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'presentation/components/background_3d.dart';
import 'presentation/components/footer.dart';
import 'presentation/components/navbar.dart';
import 'presentation/pages/certificates_page.dart';
import 'presentation/pages/contact_page.dart';
import 'presentation/pages/home_page.dart';
import 'presentation/pages/projects_page.dart';

class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'portfolio-root', [
      const Background3d(),
      div(classes: 'app-shell', [
        const Navbar(),
        Router(
          routes: [
            Route(path: '/', title: 'Accueil', builder: (context, state) => const HomePage()),
            Route(path: '/projects', title: 'Projets', builder: (context, state) => const ProjectsPage()),
            Route(path: '/certificates', title: 'Certificats', builder: (context, state) => const CertificatesPage()),
            Route(path: '/contact', title: 'Contact', builder: (context, state) => const ContactPage()),
          ],
        ),
        const SiteFooter(),
      ]),
    ]);
  }
}
