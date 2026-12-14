class Project {
  final String title;
  final String description;
  final List<String> tags;
  final String? link;
  const Project({
    required this.title,
    required this.description,
    required this.tags,
    this.link,
  });
}
