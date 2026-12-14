# portfolio

Personal portfolio of **Amal Surendran**, Software Engineer | Flutter, built with Flutter for the web.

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

The output in `build/web/` can be hosted on GitHub Pages, Firebase Hosting or Netlify.

## Credits

Fonts: [Space Grotesk](https://github.com/floriankarsten/space-grotesk), licensed under the SIL Open Font License (see `assets/fonts/OFL.txt`).
