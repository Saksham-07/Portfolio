// Portfolio content shared by the retro OS pages and the 3D room panels.

const contactEmail = 'Saksham200111@gmail.com';
const contactPhone = '+91 88104 35497';
const contactPhoneUri = 'tel:+918810435497';
const contactLinkedIn = 'https://www.linkedin.com/in/saksham-bir-singh';
const contactGithub = 'https://github.com/Saksham-07';
const contactLocation = 'Faridabad, Haryana, India';

const aboutName = 'SAKSHAM BIR SINGH';
const aboutTitle = 'FLUTTER DEVELOPER';

const aboutProfile =
    'Flutter / Mobile Application Developer with 3+ years of experience building cross-platform Android and iOS apps, plus native Android (Kotlin/Java) and Django. Strong in Riverpod, BLoC, Firebase, offline storage, testing and app releases.';

/// One-paragraph pitch shown on both contact pages.
const contactPitch =
    'Flutter developer with 3+ years of experience. I build PPMS, an Android and iOS app used daily by ~1,400 people across 13 garment factories. '
    'Open to Flutter / mobile roles: on-site, hybrid or remote, and open to relocating.';

/// Headline numbers shown at the top of both About pages.
const aboutStats = <(String, String)>[
  ('3+', 'YEARS'),
  ('~1,400', 'DAILY USERS'),
  ('13', 'FACTORIES'),
];

const aboutSkills = <(String, List<String>)>[
  ('MOBILE', ['Flutter', 'Dart', 'Kotlin', 'Java', 'Android SDK', 'iOS (Xcode)', 'React Native (Expo)', 'Material Design']),
  ('STATE MANAGEMENT & ARCHITECTURE', ['Riverpod', 'BLoC', 'Cubit', 'Provider', 'GetX', 'Zustand', 'MVVM', 'Clean Architecture']),
  ('DATA & DEVICE', ['REST APIs', 'Dio', 'Firebase', 'JSON Serialization', 'Hive', 'SQLite', 'Secure Storage', 'Push Notifications', 'RFID & QR Scanning']),
  ('QUALITY & DELIVERY', ['Unit, Widget & Integration Testing', 'App Store Connect', 'APK Distribution', 'Git', 'GitHub', 'Agile']),
  ('AI', ['LLM APIs (OpenAI, Claude, Gemini)', 'Prompt Engineering', 'Firebase ML Kit']),
  ('OTHER', ['TypeScript', 'JavaScript', 'Python', 'Django', 'SQL', 'HTML5', 'CSS3']),
];

class Job {
  const Job(this.role, this.company, this.date, this.bullets);
  final String role, company, date;
  final List<String> bullets;
}

const aboutJobs = <Job>[
  Job('Flutter Developer (Mobile + Web)', 'Paramount Product Private Limited', 'Jan 2024 - Present', [
    'Built and shipped PPMS, a Flutter app (Android + iOS) used daily by ~1,400 employees (and growing) across 13 factories and a head office of a ~5,000-employee garment exporter.',
    'Led the full lifecycle: requirements, architecture, development, testing and releases (iOS via App Store Connect, Android via APK distribution).',
    'Architected a real-time Garment Audit module enforcing export-grade QA standards, speeding up defect logging by 50%+.',
    'Implemented RFID scanning integration for supply-chain visibility, replacing proprietary scanners with faster read speed than the legacy devices.',
    'Developed a Machine Maintenance & Repair system with automated request and approval workflows, reducing factory downtime.',
    'Implemented Riverpod state management, REST clients, secure storage and QR scanning, backed by unit, widget and integration tests.',
    'Delivered Django web apps and REST APIs with HTML/CSS/JavaScript front ends at 99.9% uptime.',
  ]),
  Job('Android Developer Trainee', 'SignCatch', 'Jan 2023 - Jul 2023', [
    'Engineered native Android screens in Java, Kotlin and XML following Material Design.',
    'Integrated RESTful services with thorough testing for stable data sync.',
  ]),
];

class KeyProject {
  const KeyProject(this.title, this.tech, this.desc);
  final String title, tech, desc;
}

const aboutKeyProjects = <KeyProject>[
  KeyProject(
      'Money Decisions',
      'React Native, Expo, TypeScript, Zustand',
      'An iOS/Android app comparing commute costs, rent vs buy, and FD vs SIP vs gold. Unit-tested finance engine, live mutual-fund data with offline caching, SVG charts and UI-thread animations. Source is on GitHub.'),
  KeyProject(
      'Real-Time Garment Audit Suite',
      'Flutter, Dart, Riverpod, REST API',
      'Multi-stage quality assurance spanning Sampling, Sewing, Finishing, End-Line and Fabric. Floor staff log defects as they find them, at any stage, so corrective action starts right away.'),
  KeyProject(
      'RFID Inventory Engine',
      'Java, Android SDK, Zebra RFID SDK',
      'Native Android app that pairs with a Zebra RFD40 reader, decodes each garment tag on the device and checks it against the packing list before saving it to the server.'),
  KeyProject(
      'Financial & Sales Dashboard',
      'Flutter, Riverpod, REST API',
      'Mobile finance and sales dashboards with skeleton-loading animations and clean summary tables.'),
  KeyProject(
      'This Portfolio',
      'Flutter Web, CustomPainter, Firebase Hosting',
      'An interactive site with a playable 1995-style Retro OS desktop and a walk-around isometric house, drawn without a game engine.'),
];

class Education {
  const Education(this.title, this.place, this.score);
  final String title, place, score;
}

const aboutEducation = <Education>[
  Education('B.Tech, Computer Science', 'J.C. Bose University of Science & Technology, YMCA, Faridabad • 2019-2023', 'CGPA: 8.1'),
];
