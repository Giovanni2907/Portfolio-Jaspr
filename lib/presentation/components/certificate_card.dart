import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../domain/entities/certificate.dart';

class CertificateCard extends StatelessComponent {
  const CertificateCard({required this.certificate, super.key});

  final Certificate certificate;

  @override
  Component build(BuildContext context) {
    return article(classes: 'certificate-card', [
      span(classes: 'eyebrow', [.text(certificate.issuer)]),
      h3([.text(certificate.name)]),
      p([.text(certificate.description)]),
      if (certificate.issuedAt != null)
        p(classes: 'muted', [.text(certificate.issuedAt!)]),
      if (certificate.url != null)
        a(
          href: certificate.url!,
          target: Target.blank,
          attributes: {'rel': 'noreferrer'},
          classes: 'text-link',
          [.text('Consulter ↗')],
        ),
    ]);
  }
}
