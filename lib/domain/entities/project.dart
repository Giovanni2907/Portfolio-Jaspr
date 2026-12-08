class Project {
  Project({
    required this.name,
    required this.description,
    required List<String> technologies,
    this.url,
  }) : technologies = List.unmodifiable(technologies);

  final String name;
  final String description;
  final List<String> technologies;
  final String? url;
}
