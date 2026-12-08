import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

class ExperienceStats extends StatelessComponent {
  const ExperienceStats({super.key});

  @override
  Component build(BuildContext context) {
    return div(classes: 'experience-stats', [
      _stat(from: 1, to: 2, label: 'Expérience Mobile'),
      _stat(from: 2, to: 3, label: 'Expérience Web'),
    ]);
  }

  Component _stat({required int from, required int to, required String label}) {
    return div(classes: 'experience-stat', [
      div(
        classes: 'experience-value',
        attributes: {'role': 'img', 'aria-label': '$from à $to ans'},
        [
          _roller(from),
          span(classes: 'experience-dash', [.text('–')]),
          _roller(to, delayMs: 150),
          span(classes: 'experience-unit', [.text('ans')]),
        ],
      ),
      span(classes: 'experience-label', [.text(label)]),
    ]);
  }

  /// Colonne de chiffres : un tour complet (0-9), puis de 0 jusqu'à la cible.
  Component _roller(int target, {int delayMs = 0}) {
    final digits = [
      for (var i = 0; i < 10; i++) i,
      for (var i = 0; i <= target; i++) i,
    ];

    return span(
      classes: 'roller',
      attributes: {'aria-hidden': 'true'},
      [
        span(
          classes: 'roller-strip',
          attributes: {'style': '--shift: ${digits.length - 1}; animation-delay: ${delayMs}ms'},
          [
            for (final digit in digits) span(classes: 'roller-digit', [.text('$digit')]),
          ],
        ),
      ],
    );
  }
}