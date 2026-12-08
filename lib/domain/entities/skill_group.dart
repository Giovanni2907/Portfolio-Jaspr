class SkillGroup {
  SkillGroup({required this.category, required List<String> skills}) : skills = List.unmodifiable(skills);

  final String category;
  final List<String> skills;
}
