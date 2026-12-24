import '../models/profile_model.dart';
import '../models/project_model.dart';
import '../models/skill_category_model.dart';
import '../models/social_link_model.dart';

abstract class PortfolioData {
  static const profile = ProfileModel(
    name: 'Doaa ABDALLAH',
    title: 'Flutter Mobile Application Developer',
    location: 'Nuweiba, Egypt',
    email: 'dabdallh20@gmail.com',
    tagline:
        'Building thoughtful mobile experiences with clean architecture, purposeful design, and maintainable code.',
    summary:
        'I build scalable, maintainable cross-platform apps for Android, iOS and Web using Clean Architecture, SOLID principles, REST APIs and responsive UI craft.',
    highlights: [
      'Remote freelance since Nov 2025',
      'B.Sc. Computer Science, Suez Canal University',
      'ITI Flutter Development Training, 2024'
    ],
  );
  static const socials = [
    SocialLinkModel('GitHub', 'https://github.com/DoaaAbdallah1'),
    SocialLinkModel(
        'LinkedIn', 'https://www.linkedin.com/in/doaa-abdallah-199593262/'),
    SocialLinkModel('Mostaql', 'https://mostaql.com/u/doaa_selim777'),
    SocialLinkModel('Upwork',
        'https://www.upwork.com/freelancers/~0177285144b86277eb?mp_source=share'),
    SocialLinkModel('WhatsApp',
        'https://api.whatsapp.com/send/?phone=201501147373&text&type=phone_number&app_absent=0'),
  ];
  // Optional per project, after the GitHub link:
  //   image: 'assets/projects/qr.png', demoUrl: 'https://...',

static const projects = [
  ProjectModel(
    'أمهات نشأن عظماء',
    'Islamic / Educational Application',
    'An educational Islamic application featuring organized audio lessons about influential mothers in Islamic history.',
    [
      'Organized audio lessons',
      'Background audio playback',
      'Audio playback controls',
      'Playback progress tracking',
      'Continue listening while using other apps',
    ],
    [
      'Flutter',
      'Dart',
      'State Management',
      'Audio Playback',
      'Structured Architecture',
    ],
    'https://github.com/DoaaAbdallah1',
    image: 'assets/projects/1.png',
    demoUrl:
        'https://play.google.com/store/apps/details?id=com.doaasoft.fakh_tahera&hl=ar',
  ),

  ProjectModel(
    'QR & Barcode App',
    'Utility / Productivity',
    'Generate and scan QR codes and barcodes.',
    [
      'Real-time scanning',
      'Multiple formats',
      'Scan history',
      'Categorized results',
      'Light and dark themes',
    ],
    [
      'Flutter',
      'Dart',
      'Provider',
      'mobile_scanner',
      'SharedPreferences',
      'Permission Handler',
    ],
    'https://github.com/DoaaAbdallah1/QR-Barcode-App',
    image: 'assets/projects/01.png',
    demoUrl:
        'https://github.com/user-attachments/assets/4d5a98b9-512f-47b3-8223-ceebcff1b0ed',
  ),


  ProjectModel(
    'Islami App',
    'Islamic / Lifestyle',
    'An Islamic companion app for daily worship.',
    [
      'Quran reading',
      'Hadith collection',
      'Digital Tasbeeh',
      'Islamic radio',
      'Prayer times interface',
      'Recently read Surahs',
      'Theme customization',
    ],
    [
      'Flutter',
      'Dart',
      'Provider',
      'SharedPreferences',
      'Custom UI Components',
    ],
    'https://github.com/DoaaAbdallah1/islami-app',
    image: 'assets/projects/03.png',
  ),

  ProjectModel(
    'Space App',
    'Science / Educational Technology',
    'An interactive solar system explorer that allows users to discover planets and explore scientific information.',
    [
      'Solar system exploration',
      'Interactive planet navigation',
      'Detailed planetary information',
      '3D planet models',
      'Engaging visual experience',
    ],
    [
      'Flutter',
      'Dart',
      'REST APIs',
      'Custom UI Components',
      'Animations',
    ],
    'https://github.com/DoaaAbdallah1/space_app',
    image: 'assets/projects/07.png',
  ),

  ProjectModel(
    'MathSnap AI',
    'AI / Educational Technology',
    'AI-powered math expression recognition with a Python backend.',
    [
      'Camera and gallery input',
      'FastAPI integration',
      'Expression processing',
      'SymPy integration',
    ],
    [
      'Flutter',
      'Dart',
      'Python',
      'FastAPI',
      'PyTorch',
      'SymPy',
    ],
    'https://github.com/DoaaAbdallah1/mathsnap_ai2',
    image: 'assets/projects/05.png',
  ),

  ProjectModel(
    'Advanced Settings App',
    'Application Architecture / UI Customization',
    'Scalable settings management with reusable architecture.',
    [
      'Multiple themes',
      'Arabic & English',
      'Persistent preferences',
      'Dynamic UI customization',
    ],
    [
      'Flutter',
      'Dart',
      'Provider',
      'Clean Architecture',
      'SharedPreferences',
    ],
    'https://github.com/DoaaAbdallah1/advanced_settings_app',
    image: 'assets/projects/04.png',
  ),

  ProjectModel(
    'Pizza Mobile App',
    'Food & Beverage / UI & Animation',
    'An interactive pizza ordering experience with smooth animations and engaging UI.',
    [
      'Animated splash screen',
      'Animated pizza carousel',
      'Multiple pizza sizes (Small, Medium, Large)',
      'Dynamic price updates',
      'Hero animations',
      'Smooth page transitions',
      'Interactive product selection',
    ],
    [
      'Flutter',
      'Dart',
      'AnimationController',
      'AnimatedBuilder',
      'AnimatedContainer',
      'Hero',
      'carousel_slider',
    ],
    'https://github.com/DoaaAbdallah1/Pizza-Mobile-App-UI-Animation.git',
    image: 'assets/projects/06.png',
  ),

  ProjectModel(
    'Pixel Flow',
    'Creative UI / Custom Graphics',
    'Interactive visual project built on custom rendering.',
    [
      'Custom rendering',
      'Interactive LED dot grid',
      'Pixel-based effects',
    ],
    [
      'Flutter',
      'Dart',
      'CustomPainter',
      'Canvas API',
    ],
    'https://github.com/DoaaAbdallah1/Pixel-Flow',
    image: 'assets/projects/08.png',
  ),
];

  static const skills = [
    SkillCategoryModel('Core Development',
        ['Flutter', 'Dart', 'OOP', 'Async Programming', 'Cross-Platform']),
    SkillCategoryModel('Architecture & Patterns', [
      'Clean Architecture',
      'SOLID',
      'MVVM',
      'Feature-First',
      'Repository Pattern',
      'DI'
    ]),
    SkillCategoryModel(
        'State Management', ['Flutter Bloc / Cubit', 'Provider', 'Riverpod']),
    SkillCategoryModel('Backend & APIs', [
      'RESTful APIs',
      'Dio',
      'JSON Serialization',
      'Firebase',
      'Auth',
      'Error Handling'
    ]),
    SkillCategoryModel('Local Storage & Databases', [
      'Hive',
      'SharedPreferences',
      'SQLite',
      'Local Persistence',
      'Caching'
    ]),
    SkillCategoryModel('UI/UX & Animation', [
      'Material Design',
      'Custom Widgets',
      'CustomPainter',
      'Flutter Animations',
      'Responsive Layouts',
      'RTL/LTR'
    ]),
    SkillCategoryModel('Development Tools', [
      'Android Studio',
      'VS Code',
      'Git',
      'GitHub',
      'Postman',
      'Figma',
      'Flutter DevTools'
    ]),
  ];
}
