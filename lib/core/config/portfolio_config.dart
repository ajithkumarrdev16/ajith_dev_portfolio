import 'package:flutter/material.dart';

/// Personal and hero media configuration. Update values here to customize content.
@immutable
class ProfileConfig {
  const ProfileConfig({
    required this.fullName,
    required this.displayName,
    required this.monogram,
    required this.role,
    required this.heroSubtitle,
    required this.heroIntro,
    required this.experienceLabel,
    required this.experienceYears,
    required this.featuredProjectsCount,
    required this.locationUpper,
    required this.locationFull,
    required this.locationShort,
    required this.email,
    required this.phone,
    required this.linkedInUrl,
    required this.githubUrl,
    required this.resumeUrl,
    required this.resumeRelativePath,
    required this.resumeFileName,
    required this.heroVideoAssetPath,
    required this.heroFallbackImageAssetPath,
    required this.profileImageAssetPath,
    required this.aboutHeading,
    required this.aboutParagraphs,
    required this.aboutHighlights,
  });

  final String fullName;
  final String displayName;
  final String monogram;
  final String role;
  final String heroSubtitle;
  final String heroIntro;
  final String experienceLabel;
  final int experienceYears;
  final int featuredProjectsCount;
  final String locationUpper;
  final String locationFull;
  final String locationShort;
  final String email;
  final String phone;
  final String linkedInUrl;

  /// Configurable GitHub URL. Leave empty to keep GitHub button hidden until set.
  final String githubUrl;

  /// Hosted PDF Resume URL for mobile/external downloads.
  final String resumeUrl;

  /// Relative web path served by Firebase Hosting and local web builds.
  final String resumeRelativePath;

  /// Suggested download filename for the resume PDF.
  final String resumeFileName;

  final String heroVideoAssetPath;
  final String heroFallbackImageAssetPath;
  final String profileImageAssetPath;

  final String aboutHeading;
  final List<String> aboutParagraphs;
  final List<String> aboutHighlights;
}

/// Editorial technical skill group.
@immutable
class SkillCategoryConfig {
  const SkillCategoryConfig({
    required this.id,
    required this.title,
    required this.icon,
    required this.skills,
    this.highlightedSkills = const {},
  });

  final String id;
  final String title;
  final IconData icon;
  final List<String> skills;
  final Set<String> highlightedSkills;
}

/// Professional career milestone record.
@immutable
class ExperienceConfig {
  const ExperienceConfig({
    required this.company,
    required this.role,
    required this.period,
    required this.responsibilities,
    this.isCurrent = false,
  });

  final String company;
  final String role;
  final String period;
  final List<String> responsibilities;
  final bool isCurrent;
}

/// Academic credential record.
@immutable
class EducationConfig {
  const EducationConfig({
    required this.degree,
    required this.institution,
    required this.duration,
    required this.percentage,
  });

  final String degree;
  final String institution;
  final String duration;
  final String percentage;
}

/// Portfolio project showcase configuration.
@immutable
class ProjectConfig {
  const ProjectConfig({
    required this.id,
    required this.numberLabel,
    required this.title,
    required this.subtitle,
    required this.industry,
    required this.description,
    required this.contributions,
    required this.technologies,
    required this.imageAssetPath,
    this.backgroundVideoAssetPath,
    this.enableSubtleMotionBackdrop = false,
    this.playStoreUrl,
    this.appStoreUrl,
  });

  final String id;
  final String numberLabel;
  final String title;
  final String subtitle;
  final String industry;
  final String description;
  final List<String> contributions;
  final List<String> technologies;
  final String imageAssetPath;

  /// Optional configurable showcase video asset path for select projects.
  final String? backgroundVideoAssetPath;

  /// Enables subtle motion treatment on the showcase thumbnail when desired.
  final bool enableSubtleMotionBackdrop;

  /// Optional store URLs. Rendered only when real URLs are configured.
  final String? playStoreUrl;
  final String? appStoreUrl;
}

/// Single source of truth for all editable portfolio copy, media, and links.
abstract final class PortfolioConfig {
  static const ProfileConfig profile = ProfileConfig(
    fullName: 'Ajith Kumar R',
    displayName: 'AJITH KUMAR.',
    monogram: 'AJ.',
    role: 'Flutter Developer',
    heroSubtitle: 'Flutter Developer & Mobile Application Engineer.',
    heroIntro:
        'I build beautiful, scalable and high-performance mobile applications for Android and iOS. I transform ideas into functional digital experiences using Flutter, clean architecture and modern technologies.',
    experienceLabel: '3 YEARS OF EXPERIENCE',
    experienceYears: 3,
    featuredProjectsCount: 5,
    locationUpper: 'CHENNAI, INDIA',
    locationFull: 'Medavakkam, Chennai, India',
    locationShort: 'Chennai, India',
    email: 'ajithkumar.rdev16@gmail.com',
    phone: '+91 98430 92710',
    linkedInUrl: 'https://linkedin.com/in/ajith-ravi-ab72a5255',
    githubUrl: '',
    resumeUrl: 'https://ajith-dev-portfolio.web.app/resume/Ajith_Kumar_R_Resume.pdf',
    resumeRelativePath: 'resume/Ajith_Kumar_R_Resume.pdf',
    resumeFileName: 'Ajith_Kumar_R_Resume.pdf',
    heroVideoAssetPath: 'assets/videos/hero_workspace.mp4',
    heroFallbackImageAssetPath: 'assets/images/hero_workspace.jpg',
    profileImageAssetPath: 'assets/images/profile_portrait.jpg',
    aboutHeading: 'Building digital experiences with purpose.',
    aboutParagraphs: [
      'I am a Flutter Developer with 3 years of experience developing cross-platform mobile applications across Android and iOS.',
      'My experience includes healthcare, food delivery, rental marketplaces, jewellery applications and workplace cafeteria platforms.',
      'I focus on clean architecture, reusable components, API integrations, responsive interfaces and performance.',
    ],
    aboutHighlights: [
      'Cross-platform Android and iOS development.',
      'Production application development.',
      'Clean Architecture and state management.',
      'REST API and Firebase integration.',
      'Third-party SDK and payment gateway integration.',
    ],
  );

  static const List<SkillCategoryConfig> skillCategories = [
    SkillCategoryConfig(
      id: 'mobile',
      title: 'MOBILE DEVELOPMENT',
      icon: Icons.smartphone_outlined,
      skills: ['Flutter', 'Dart', 'Android', 'iOS', 'Responsive UI'],
      highlightedSkills: {'Flutter', 'Dart'},
    ),
    SkillCategoryConfig(
      id: 'state',
      title: 'STATE MANAGEMENT',
      icon: Icons.account_tree_outlined,
      skills: ['BLoC', 'Cubit', 'MobX', 'Provider', 'GetX'],
      highlightedSkills: {'BLoC', 'Cubit'},
    ),
    SkillCategoryConfig(
      id: 'architecture',
      title: 'ARCHITECTURE',
      icon: Icons.layers_outlined,
      skills: ['Clean Architecture', 'MVVM', 'MVC', 'Repository Pattern'],
      highlightedSkills: {'Clean Architecture'},
    ),
    SkillCategoryConfig(
      id: 'api_backend',
      title: 'API & BACKEND',
      icon: Icons.sync_alt_outlined,
      skills: ['REST APIs', 'Dio', 'HTTP', 'Ktor'],
      highlightedSkills: {'REST APIs', 'Dio'},
    ),
    SkillCategoryConfig(
      id: 'firebase',
      title: 'FIREBASE',
      icon: Icons.local_fire_department_outlined,
      skills: [
        'Firebase Authentication',
        'Firebase Cloud Messaging',
        'Firestore',
        'Crashlytics',
      ],
      highlightedSkills: {'Firestore', 'Firebase Cloud Messaging'},
    ),
    SkillCategoryConfig(
      id: 'payments_maps',
      title: 'PAYMENTS & MAPS',
      icon: Icons.payments_outlined,
      skills: [
        'Razorpay',
        'Stripe',
        'TWINT',
        'Google Maps',
        'Places API',
        'Geolocation',
      ],
      highlightedSkills: {'Razorpay', 'Stripe', 'TWINT'},
    ),
    SkillCategoryConfig(
      id: 'storage',
      title: 'STORAGE & DATABASE',
      icon: Icons.storage_outlined,
      skills: [
        'SQLite',
        'Hive',
        'SharedPreferences',
        'MongoDB',
        'PostgreSQL',
      ],
      highlightedSkills: {'SQLite', 'PostgreSQL'},
    ),
    SkillCategoryConfig(
      id: 'tools',
      title: 'TOOLS',
      icon: Icons.build_outlined,
      skills: [
        'Git',
        'GitHub',
        'GitLab',
        'Android Studio',
        'VS Code',
        'Xcode',
        'Postman',
        'Figma',
        'Play Store',
        'App Store',
        'TestFlight',
      ],
      highlightedSkills: {'Git', 'Play Store', 'App Store'},
    ),
    SkillCategoryConfig(
      id: 'other',
      title: 'OTHER TECHNOLOGIES',
      icon: Icons.extension_outlined,
      skills: ['Kotlin', 'Sanity CMS', 'Agora SDK', 'Socket.IO'],
      highlightedSkills: {'Agora SDK', 'Socket.IO'},
    ),
  ];

  static const List<ExperienceConfig> experiences = [
    ExperienceConfig(
      company: 'Team Tweaks Technologies',
      role: 'Flutter Developer',
      period: 'November 2025 – Present',
      isCurrent: true,
      responsibilities: [
        'Develop and maintain Flutter applications using Clean Architecture and BLoC state management.',
        'Integrate REST APIs and payment gateways, including Razorpay and Stripe.',
      ],
    ),
    ExperienceConfig(
      company: 'Fullstackio Technology Private Limited',
      role: 'Flutter Developer',
      period: 'October 2024 – November 2025',
      responsibilities: [
        'Built responsive Flutter user interfaces using Dart.',
        'Managed application state using MobX and Provider.',
        'Developed backend services using Ktor.',
        'Worked with MongoDB and PostgreSQL databases.',
        'Integrated Agora SDK for real-time communication.',
      ],
    ),
    ExperienceConfig(
      company: 'MDQuality Apps Solutions',
      role: 'Flutter Developer',
      period: 'June 2024 – September 2024',
      responsibilities: [
        'Developed Flutter applications following MVC architecture.',
        'Used GetX and Provider for state management.',
        'Integrated REST APIs.',
        'Integrated Firebase Authentication and Firebase Cloud Messaging.',
      ],
    ),
    ExperienceConfig(
      company: 'WDCLO Edutainment Private Limited',
      role: 'Flutter Developer – Implant Training',
      period: 'October 2023 – February 2024',
      responsibilities: [
        'Completed implant training in a Flutter development role.',
      ],
    ),
  ];

  static const EducationConfig education = EducationConfig(
    degree: 'B.Sc. Computer Science',
    institution: 'Bharath University College',
    duration: '2020 – 2023',
    percentage: '78.9%',
  );

  static const List<ProjectConfig> projects = [
    ProjectConfig(
      id: 'semingo',
      numberLabel: '01',
      title: 'SEMINGO',
      subtitle: 'Swiss Gold & Jewellery Application',
      industry: 'Gold & Jewellery',
      description:
          'A mobile application for the Swiss market that enables customers to purchase jewellery, customize designs, manage orders and participate in gold savings programmes.',
      contributions: [
        'Authentication and OTP verification.',
        'Guest browsing.',
        'Jewellery catalogue and product customization.',
        'Cart and checkout.',
        'Live gold pricing.',
        'TWINT and payment card integration.',
        'Made-to-order jewellery workflows.',
        'Monthly Savings and Flexi Savings.',
        'Lucky Draw.',
        'Multilingual support and push notifications.',
      ],
      technologies: [
        'Flutter',
        'Dart',
        'BLoC',
        'Clean Architecture',
        'REST APIs',
        'Dio',
        'Firebase',
        'GetIt',
        'SharedPreferences',
        'TWINT',
      ],
      imageAssetPath: 'assets/images/project_semingo.jpg',
      enableSubtleMotionBackdrop: true,
    ),
    ProjectConfig(
      id: 'ungarent',
      numberLabel: '02',
      title: 'UNGARENT',
      subtitle: 'Rental Marketplace',
      industry: 'Rental Marketplace',
      description:
          'A cross-platform rental marketplace connecting property owners and tenants through role-based experiences.',
      contributions: [
        'Tenant property search.',
        'Save and enquire about rental properties.',
        'Owner property listing and management.',
        'Location-based property search.',
        'Google Maps integration.',
        'Firebase Cloud Messaging.',
        'Camera and gallery uploads.',
        'In-app image cropping.',
        'Direct call and email actions.',
      ],
      technologies: [
        'Flutter',
        'Dart',
        'Firebase Cloud Messaging',
        'Google Maps API',
        'REST APIs',
        'Git',
      ],
      imageAssetPath: 'assets/images/project_ungarent.jpg',
    ),
    ProjectConfig(
      id: 'care-daily',
      numberLabel: '03',
      title: 'CARE DAILY',
      subtitle: 'Healthcare & Care Management Platform',
      industry: 'Healthcare',
      description:
          'A healthcare platform consisting of Care Daily Pro for staff, Care Daily Family for family members and Care Daily Client for clients.',
      contributions: [
        'Staff dashboard.',
        'Client profiles.',
        'Visit management.',
        'Care plans.',
        'Medication tracking.',
        'Visit schedules.',
        'Care updates.',
        'Push notifications.',
        'Android and iOS release support.',
      ],
      technologies: [
        'Flutter',
        'Dart',
        'REST APIs',
        'Firebase',
        'Push Notifications',
      ],
      imageAssetPath: 'assets/images/project_caredaily.jpg',
    ),
    ProjectConfig(
      id: 'mealhood',
      numberLabel: '04',
      title: 'MEALHOOD',
      subtitle: 'Home Food Delivery Platform',
      industry: 'Food Delivery',
      description:
          'A Bangalore-focused home food delivery platform with separate User and Seller applications.',
      contributions: [
        'Authentication.',
        'Food browsing.',
        'Cart and checkout.',
        'Order management.',
        'Seller management.',
        'Razorpay payment integration.',
        'Firebase notifications.',
        'Socket.IO real-time order updates.',
        'Bug fixing and performance improvements.',
      ],
      technologies: [
        'Flutter',
        'Dart',
        'BLoC',
        'Clean Architecture',
        'REST APIs',
        'Firebase',
        'Socket.IO',
        'Razorpay',
      ],
      imageAssetPath: 'assets/images/project_mealhood.jpg',
      enableSubtleMotionBackdrop: true,
    ),
    ProjectConfig(
      id: 'brake-time',
      numberLabel: '05',
      title: 'BRAKE TIME',
      subtitle: 'Workplace Cafeteria Food Technology Platform',
      industry: 'Workplace Food Tech',
      description:
          'A workplace food technology platform connecting employees, employers and independent cafeteria vendors through a cashless ordering and order-management experience.',
      contributions: [
        'Employee food ordering.',
        'Digital food card.',
        'Wallet-based transactions.',
        'Cashless payment workflows.',
        'Real-time order updates.',
        'Vendor application workflows.',
        'Secure login and account management.',
      ],
      technologies: [
        'Flutter',
        'Dart',
      ],
      imageAssetPath: 'assets/images/project_braketime.jpg',
    ),
  ];
}
