class SocialLink {
  final String label;
  final String url;

  /// Path to an SVG icon asset shown next to the label.
  final String icon;
  const SocialLink(this.label, this.url, {required this.icon});
}
