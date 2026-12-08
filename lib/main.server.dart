/// The entrypoint for the server environment.
library;

import 'package:jaspr/dom.dart';
import 'package:jaspr/server.dart';

import 'main.server.options.dart';
import 'app.dart';

void main() {
  Jaspr.initializeApp(options: defaultServerOptions);
  runApp(Document(
    title: 'Giovanni Marcelo · Portfolio',
    head: [
    link(rel: 'preconnect', href: 'https://fonts.googleapis.com'),
    link(
      rel: 'preconnect',
      href: 'https://fonts.gstatic.com',
      attributes: {'crossorigin': ''},
    ),
    link(
      rel: 'stylesheet',
      href: 'https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600&family=Space+Grotesk:wght@600;700&display=swap',
    ),
    link(rel: 'stylesheet', href: 'styles.css'),
  ],
    styles: [css.import('/styles.css')],
    body: App(),
  ));
}
