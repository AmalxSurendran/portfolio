# portfolio

Personal portfolio of **Amal Surendran**, Software Engineer | Flutter.

**Live site:** https://amalxsurendran.github.io/portfolio/

I build secure, scalable mobile and web apps with Flutter, currently in the fintech domain. This site showcases my experience, skills and projects, including the NxtTrade stock trading app and eKYC / Re-KYC SDKs, and is itself a Flutter web app built with clean architecture.

## Features

- Responsive single-page layout for desktop, tablet and mobile
- Scroll-in, hover and typing animations, plus floating SVG illustrations
- Custom animated loading screen and app icon
- Sections: About, Skills, Experience, Education, Projects and Contact

## Architecture

The app follows clean architecture:

```
lib/
├─ main.dart                     runApp + MaterialApp
├─ shared/
│  ├─ theme/                     AppColors, AppTheme
│  ├─ widgets/                   reusable animations
│  └─ utils/
└─ features/portfolio/
   ├─ domain/                    entities, repository interface, GetPortfolio use case
   ├─ data/                      local data source + repository implementation
   └─ presentation/              page and section widgets
```

Content lives in `lib/features/portfolio/data/datasources/portfolio_local_data_source.dart`.

## Run

```bash
flutter pub get
flutter run -d chrome
```

## Build for the web

```bash
flutter build web
```

## CI/CD

- **CI** (`.github/workflows/ci.yml`): on every pull request and every push to other branches, checks formatting, runs `flutter analyze` and the tests, and builds the web app.
- **CD** (`.github/workflows/deploy.yml`): on every push to `main`, runs the same checks and, if they pass, builds the site and publishes it to GitHub Pages.

So any change pushed to `main` goes live at https://amalxsurendran.github.io/portfolio/ within a few minutes.

## Credits

Fonts: [Space Grotesk](https://github.com/floriankarsten/space-grotesk), licensed under the SIL Open Font License (see `assets/fonts/OFL.txt`).
