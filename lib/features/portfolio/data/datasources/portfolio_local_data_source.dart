import '../../domain/entities/education.dart';
import '../../domain/entities/experience.dart';
import '../../domain/entities/portfolio.dart';
import '../../domain/entities/project.dart';
import '../../domain/entities/social_link.dart';

/// All portfolio content. Edit this to change what the site shows.
class PortfolioLocalDataSource {
  const PortfolioLocalDataSource();

  Portfolio load() => _portfolio;

  // Add `link:` to a project to make its card clickable.
  static const _portfolio = Portfolio(
    name: 'Amal Surendran',
    role: 'Software Engineer | Flutter',
    roles: [
      'Software Engineer | Flutter',
      'Cross-platform Developer',
      'Mobile App Developer',
      'Flutter Web Developer',
    ],
    tagline:
        'I build secure, scalable mobile and web apps with Flutter, '
        'currently in the fintech domain.',
    location: 'Kochi, Kerala, India',
    email: 'amalsurendran303@gmail.com',
    about:
        'I\'m a Flutter developer who builds high-quality, scalable mobile '
        'and web applications. I currently work in the fintech domain, where '
        'I focus on secure, reliable apps built on a clean, well-structured '
        'architecture that stays easy to maintain and extend.\n\n'
        'My work spans mobile apps, Flutter web and custom SDK development. '
        'I enjoy taking features from idea to production, working with '
        'Firebase, REST APIs and Git, and writing clean code that performs '
        'well at scale. Let\'s connect!',
    skills: {
      'Flutter': ['Flutter', 'Dart', 'Flutter Web', 'SDK Development'],
      'Architecture': ['BLoC', 'GetX', 'Clean Architecture', 'Clean Code'],
      'Tools & Services': ['Firebase', 'REST APIs', 'Dio', 'Git'],
    },
    experience: [
      Experience(
        role: 'Software Engineer (Flutter)',
        company: 'IOURING Private Limited',
        period: 'Feb 2025 — Present',
        location: 'Chennai, Tamil Nadu, India',
        points: [
          'Building secure, reliable Flutter apps in the fintech domain.',
          'Developing custom SDKs and responsive Flutter web solutions with clean architecture.',
        ],
      ),
      Experience(
        role: 'Flutter Developer',
        company: 'Global Health Opinion (GHO)',
        period: 'Jul 2024 — Dec 2024',
        location: 'Kochi, Kerala, India',
        points: [
          'Developed high-performance, cross-platform mobile apps that help people around the world make better health decisions.',
          'Built with GetX and Dio, focusing on apps that are simple, engaging, accurate and dependable.',
        ],
      ),
      Experience(
        role: 'Flutter Developer Intern',
        company: 'Mentorow',
        period: 'Sep 2023 — Jul 2024',
        location: 'Kochi, Kerala, India',
        points: [
          'Built Flutter apps on real-world projects and grew into mentoring and training other aspiring Flutter developers.',
        ],
      ),
    ],
    education: [
      Education(
        degree: 'B.Tech, Electrical and Electronics Engineering',
        school: 'Government Engineering College Idukki',
        period: '2016 — 2020',
      ),
    ],
    certifications: [
      'Flutter Developer Intern',
      'Solar Energy - Solar Technology and its Use Worldwide',
    ],
    projects: [
      Project(
        title: 'NxtTrade',
        description: 'A stock trading app built with Flutter, letting users trade and track stocks through a secure, fast and reliable experience.',
        tags: ['Flutter', 'Fintech', 'Stock Trading'],
      ),
      Project(
        title: 'Fintech SDKs: eKYC & Re-KYC',
        description: 'Custom Flutter SDKs for eKYC onboarding and Re-KYC verification, running on web, iOS and Android from a single codebase: secure, reusable modules built on clean architecture.',
        tags: ['Flutter', 'SDK', 'Web', 'iOS', 'Android', 'eKYC', 'Re-KYC'],
      ),
      Project(
        title: 'Global Health Opinion',
        description: 'Cross-platform health app helping people worldwide get expert opinions and make better health decisions.',
        tags: ['Flutter', 'GetX', 'Dio'],
      ),
      Project(
        title: 'Flutter Web Solutions',
        description: 'Responsive Flutter web applications that work smoothly across desktop, tablet and mobile.',
        tags: ['Flutter Web', 'Responsive', 'BLoC'],
      ),
    ],
    socials: [
      SocialLink(
        'github.com/AmalxSurendran',
        'https://github.com/AmalxSurendran',
        icon: 'assets/icons/github.svg',
      ),
      SocialLink(
        'linkedin.com/in/amalxsurendran',
        'https://www.linkedin.com/in/amalxsurendran',
        icon: 'assets/icons/linkedin.svg',
      ),
    ],
  );
}
