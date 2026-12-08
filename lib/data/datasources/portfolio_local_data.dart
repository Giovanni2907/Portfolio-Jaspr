import '../../domain/entities/certificate.dart';
import '../../domain/entities/experience.dart';
import '../../domain/entities/project.dart';
import '../../domain/entities/skill_group.dart';

abstract final class PortfolioLocalData {
  static final projects = List<Project>.unmodifiable([
    Project(
      name: 'SALUS',
      description: 'Un projet numérique dédié à la santé et au bien-être.',
      technologies: ['Flutter', 'Dart'],
    ),
    Project(
      name: 'GitStats Viewer',
      description: 'Une interface pour explorer et visualiser des statistiques GitHub.',
      technologies: ['React', 'GitHub API'],
    ),
    Project(
      name: 'Projet H',
      description: 'Un projet web conçu pour transformer une idée en expérience claire.',
      technologies: ['Next.js', 'TypeScript'],
    ),
    Project(
      name: 'MoneyFlow',
      description: 'Une application de suivi et de visualisation des finances personnelles.',
      technologies: ['Flutter', 'Dart'],
    ),
  ]);

  static const certificates = <Certificate>[
    Certificate(
      name: 'Formation Flutter',
      issuer: 'nextFlutter',
      description: 'Formation et certification autour du développement Flutter.',
    ),
    Certificate(
      name: 'Formation au développement numérique',
      issuer: 'Orange Digital Center',
      description: 'Parcours de formation aux outils et pratiques du numérique.',
    ),
  ];

  static final skillGroups = List<SkillGroup>.unmodifiable([
    SkillGroup(category: 'Mobile', skills: ['Flutter', 'Dart']),
    SkillGroup(category: 'Web', skills: ['React', 'Next.js', 'Jaspr']),
    SkillGroup(category: 'Backend', skills: ['FastAPI', 'PostgreSQL']),
  ]);

  static const experience = <Experience>[
    Experience(
      role: 'Développement web',
      organization: 'Projets et apprentissage',
      period: '3–4 ans',
      description: 'Conception d’expériences web avec React, Next.js et Jaspr.',
    ),
    Experience(
      role: 'Développement mobile',
      organization: 'Projets et apprentissage',
      period: '1,5 an',
      description: 'Création d’applications mobiles avec Flutter et Dart.',
    ),
  ];
}
