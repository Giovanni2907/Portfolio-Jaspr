import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import '../../core/theme/theme_controller.dart';

@client
class Navbar extends StatefulComponent {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  var isDark = true;
  var menuOpen = false;

  @override
  void initState() {
    super.initState();
    isDark = ThemeController.readTheme() != ThemeController.light;
    ThemeController.applyTheme(
      isDark ? ThemeController.dark : ThemeController.light,
    );
  }

  void _toggleTheme() {
    setState(() {
      isDark = !isDark;
      ThemeController.applyTheme(
        isDark ? ThemeController.dark : ThemeController.light,
      );
    });
  }

  void _toggleMenu() {
    setState(() {
      menuOpen = !menuOpen;
    });
  }

  void _closeMenu() {
    if (menuOpen) {
      setState(() {
        menuOpen = false;
      });
    }
  }

  @override
  Component build(BuildContext context) {
    const links = [
      (label: 'Accueil', path: '/'),
      (label: 'Projets', path: '/projects'),
      (label: 'Certificats', path: '/certificates'),
      (label: 'Contact', path: '/contact'),
    ];

    final currentPath = context.url;

    return header(classes: 'site-header', [
      div(classes: 'header-inner', [
        div(
          events: {'click': (_) => _closeMenu()},
          [
            Link(
              to: '/',
              classes: 'wordmark',
              child: span([
                .text('Giovanni Marcelo'),
                span(classes: 'wordmark-dot', [.text('.')]),
              ]),
            ),
          ],
        ),
        button(
          classes: 'nav-burger',
          attributes: {
            'type': 'button',
            'aria-label': menuOpen ? 'Fermer le menu' : 'Ouvrir le menu',
            'aria-expanded': menuOpen.toString(),
          },
          events: {'click': (_) => _toggleMenu()},
          [.text(menuOpen ? '✕' : '☰')],
        ),
        nav(
          classes: menuOpen ? 'main-nav is-open' : 'main-nav',
          attributes: {'aria-label': 'Navigation principale'},
          [
            for (final item in links)
              div(
                events: {'click': (_) => _closeMenu()},
                [
                  Link(
                    to: item.path,
                    classes: currentPath == item.path
                        ? 'nav-link active'
                        : 'nav-link',
                    child: .text(item.label),
                  ),
                ],
              ),
            button(
              classes: 'theme-toggle',
              attributes: {
                'type': 'button',
                'aria-label': isDark
                    ? 'Activer le thème clair'
                    : 'Activer le thème sombre',
                'aria-pressed': isDark.toString(),
              },
              events: {'click': (_) => _toggleTheme()},
              [.text(isDark ? 'Clair' : 'Sombre')],
            ),
          ],
        ),
      ]),
    ]);
  }
}