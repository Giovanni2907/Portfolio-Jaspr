import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../../data/datasources/portfolio_local_data.dart';
import '../components/certificate_card.dart';

class CertificatesPage extends StatelessComponent {
  const CertificatesPage({super.key});

  @override
  Component build(BuildContext context) {
    return main_(classes: 'content-width page-content', [
      div(classes: 'section-heading', [
        span(classes: 'eyebrow', [.text('Apprentissage continu')]),
        h1([.text('Certificats')]),
      ]),
      div(classes: 'card-grid', [
        for (final certificate in PortfolioLocalData.certificates) CertificateCard(certificate: certificate),
      ]),
    ]);
  }
}
