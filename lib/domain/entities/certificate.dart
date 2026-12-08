class Certificate {
  const Certificate({
    required this.name,
    required this.issuer,
    required this.description,
    this.issuedAt,
    this.url,
  });

  final String name;
  final String issuer;
  final String description;
  final String? issuedAt;
  final String? url;
}
