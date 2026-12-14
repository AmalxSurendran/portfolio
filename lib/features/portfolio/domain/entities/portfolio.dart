import 'education.dart';
import 'experience.dart';
import 'project.dart';
import 'social_link.dart';

/// Everything shown on the portfolio page.
class Portfolio {
  final String name;
  final String role;

  /// Cycled through by the typing animation at the top of the page.
  final List<String> roles;
  final String tagline;
  final String location;
  final String email;
  final String about;
  final Map<String, List<String>> skills;
  final List<Experience> experience;
  final List<Education> education;
  final List<String> certifications;
  final List<Project> projects;
  final List<SocialLink> socials;

  const Portfolio({
    required this.name,
    required this.role,
    required this.roles,
    required this.tagline,
    required this.location,
    required this.email,
    required this.about,
    required this.skills,
    required this.experience,
    required this.education,
    required this.certifications,
    required this.projects,
    required this.socials,
  });
}
