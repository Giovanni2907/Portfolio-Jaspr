import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../sections/contact_section.dart';

class ContactPage extends StatelessComponent {
  const ContactPage({super.key});

  @override
  Component build(BuildContext context) {
    return main_(classes: 'page-content', [const ContactSection()]);
  }
}
