import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../core/constants/app_links.dart';

class ContactSection extends StatelessComponent {
  const ContactSection({super.key});

  @override
  Component build(BuildContext context) {
    return section(id: 'contact', classes: 'content-width section-block contact-section', [
        div(classes: 'contact-copy', [
          span(classes: 'eyebrow', [.text('Une idée en tête ?')]),
          h2([.text('Parlons de votre prochain projet.')]),
          p([.text('Envoyez-moi un message ou retrouvez-moi sur les réseaux.')]),
          div(classes: 'social-links', [
            a(href: AppLinks.github, target: Target.blank, attributes: {'rel': 'noreferrer'}, [.text('GitHub ↗')]),
            a(
              href: AppLinks.linkedIn,
              target: Target.blank,
              attributes: {'rel': 'noreferrer'},
              [.text('LinkedIn ↗')],
            ),
            a(href: AppLinks.whatsApp, target: Target.blank, attributes: {'rel': 'noreferrer'}, [.text('WhatsApp ↗')]),
          ]),
        ]),
        form(
          action: 'mailto:${AppLinks.email}',
          method: FormMethod.post,
          encType: FormEncType.text,
          classes: 'contact-form',
          [
            label(htmlFor: 'contact-name', [.text('Nom')]),
            input(
              id: 'contact-name',
              name: 'Nom',
              type: InputType.text,
              attributes: {'required': '', 'placeholder': 'Votre nom'},
            ),
            label(htmlFor: 'contact-email', [.text('Adresse e-mail')]),
            input(
              id: 'contact-email',
              name: 'E-mail',
              type: InputType.email,
              attributes: {'required': '', 'placeholder': 'vous@exemple.com'},
            ),
            label(htmlFor: 'contact-message', [.text('Message')]),
            textarea(
              id: 'contact-message',
              name: 'Message',
              required: true,
              rows: 5,
              placeholder: 'Parlez-moi de votre projet…',
              [],
            ),
            button(type: ButtonType.submit, classes: 'button button-primary', [.text('Préparer le message ↗')]),
            p(classes: 'form-note', [
              .text('Votre application de messagerie s’ouvrira avec le message préparé.'),
            ]),
          ],
        ),
    ]);
  }
}
