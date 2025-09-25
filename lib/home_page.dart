import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();

  final homeKey = GlobalKey();
  final aboutKey = GlobalKey();
  final serviceKey = GlobalKey();
  final projectsKey = GlobalKey();
  final skillsKey = GlobalKey();
  final contactKey = GlobalKey();
  final footerKey = GlobalKey();

  void _scrollTo(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollDown() {
    _scrollController.animateTo(
      _scrollController.offset + 400, // adjust scroll amount
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  void _scrollUp() {
    _scrollController.animateTo(
      _scrollController.offset - 400,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sangamesh Portfolio"),
        actions: [
          TextButton(
              onPressed: () => _scrollTo(homeKey), child: const Text("Home")),
          TextButton(onPressed: () => _scrollTo(aboutKey),
              child: const Text("About Me")),
          TextButton(onPressed: () => _scrollTo(serviceKey),
              child: const Text("Services")),
          TextButton(onPressed: () => _scrollTo(projectsKey),
              child: const Text("Projects")),
          TextButton(onPressed: () => _scrollTo(skillsKey),
              child: const Text("Skills")),
          TextButton(onPressed: () => _scrollTo(contactKey),
              child: const Text("Contact Us")),
        ],
      ),
      body: RawKeyboardListener(
        autofocus: true,
        focusNode: FocusNode(),
        onKey: (RawKeyEvent event) {
          if (event is RawKeyDownEvent) {
            if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
              _scrollController.animateTo(
                _scrollController.offset + 200, // scroll down by 200 px
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
              _scrollController.animateTo(
                _scrollController.offset - 200, // scroll up by 200 px
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
              );
            }
          }
        },
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              // ===== Hero Section =====
              Container(key: homeKey, color: Colors.black, child: const HeroSection()),

              // ===== About Me =====
              Container(key: aboutKey,color: Colors.black, child: const AboutMeSection()),

              // ===== Services =====
              Container(key: serviceKey,color: Colors.black, child: const ServicesSection()),

              // const SizedBox(height: 60),

              // ===== Projects =====
              Container(key: projectsKey, color: Colors.black, child: const ProjectsSection()),

              // const SizedBox(height: 60),

              // ===== Skills =====
              Container(key: skillsKey, color: Colors.black, child: const SkillsSection()),

              // const SizedBox(height: 60),

              // ===== Contact =====
              Container(key: contactKey, color: Colors.black, child: const ContactSection()),
              Container(key: footerKey, color: Colors.black, child: const FooterSection ()),
            ],
          ),
        ),
      ),
    );
  }
}
  class SectionContainer extends StatelessWidget {
  final String title;
  final Widget child;

  const SectionContainer({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 16),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min, // <-- shrink-wrap
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold, color: Colors.white70
            ),
          ),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }
}




// ===== Project Card =====
class ProjectCard extends StatelessWidget {
  final String title;
  final String subtitle;

  const ProjectCard({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SizedBox(
        width: 180,
        height: 120,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.apps, size: 30, color: Colors.indigo),
              const Spacer(),
              Text(title,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}


// ===== Hero Section with AI/Tech Theme =====
class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(); // endless animation
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 500,
      child: Stack(
        children: [
          // Animated AI-style Background
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return CustomPaint(
                size: MediaQuery.of(context).size,
                painter: _AIPatternPainter(progress: _controller.value),
              );
            },
          ),
          // Centered Content
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text(
                    "🚀 Building Intelligent Software & AI-Powered Apps",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Hi, I’m Sangamesh — a mobile & web developer crafting futuristic apps with Flutter, native Android, and AI-driven solutions.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Specialized in cross-platform development, scalable architecture, and integrating AI into everyday applications.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white60,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


// ===== About Me Section with Horizontal Cards & AI Background =====
class AboutMeSection extends StatefulWidget {
  const AboutMeSection({super.key});

  @override
  State<AboutMeSection> createState() => _AboutMeSectionState();
}

class _AboutMeSectionState extends State<AboutMeSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 350, // slightly taller for cards
      child: Stack(
        children: [
          // Animated AI-style Background
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return CustomPaint(
                size: MediaQuery.of(context).size,
                painter: _AIPatternPainter(progress: _controller.value),
              );
            },
          ),

          // Centered Horizontal Cards
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  bool isMobile = constraints.maxWidth < 900;
                  return Flex(
                    direction: isMobile ? Axis.vertical : Axis.horizontal,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: const [
                      _AboutCard(
                        icon: Icons.person,
                        title: "About Me",
                        description:
                        "I’m Sangamesh, a Mobile & Web Developer specializing in Flutter, native Android, and AI-driven solutions. I build scalable, high-performance apps.",
                      ),
                      _AboutCard(
                        icon: Icons.group,
                        title: "Who We Are",
                        description:
                        "Collaboration and innovation drive us. Together, we deliver meaningful, intelligent digital products that combine design, performance, and AI.",
                      ),
                      _AboutCard(
                        icon: Icons.psychology,
                        title: "Our Philosophy",
                        description:
                        "Software should empower people. We create intelligent, human-centered applications with AI integration, future-ready architectures, and elegant design.",
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ===== Single About Card =====
class _AboutCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _AboutCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        elevation: 6,
        margin: const EdgeInsets.all(12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        color: Colors.white.withOpacity(0.08),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Colors.tealAccent),
              const SizedBox(height: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: Colors.white70,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ServicesSection extends StatefulWidget {
  const ServicesSection({super.key});

  @override
  State<ServicesSection> createState() => _ServicesSectionState();
}

class _ServicesSectionState extends State<ServicesSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(); // continuous subtle movement
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Animated AI-style Background
        AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return CustomPaint(
              size: MediaQuery.of(context).size,
              painter: _AIPatternPainter(progress: _controller.value),
            );
          },
        ),
        // Section Content
        SectionContainer(
          title: "Services",
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Wrap(
              spacing: 16,
              runSpacing: 16,
              alignment: WrapAlignment.center,
              children: const [
                ServiceCard(
                  icon: Icons.phone_android,
                  title: "Native Android Development",
                  description:
                  "I build high-performance, feature-rich Android applications using Java and Kotlin. My focus is on creating apps with clean architecture, efficient memory management, and smooth UI/UX. I implement modern Android components like Jetpack, Room, LiveData, and Retrofit, ensuring maintainable and scalable code. Whether it’s a consumer-facing app or enterprise solution, I deliver native apps optimized for performance and reliability.",
                ),
                ServiceCard(
                  icon: Icons.flutter_dash,
                  title:
                  "Flutter Development - Cross-platform Mobile Application (Android + iOS)",
                  description:
                  "I create beautiful, high-performance cross-platform applications using Flutter, targeting Android, iOS, and Web. Leveraging a single codebase, I deliver apps with a consistent UI/UX across all platforms, integrated with Firebase, REST APIs, and modern state management solutions like Provider or Riverpod. The focus is on responsive layouts, fast performance, and maintainable architecture to scale as your business grows.",
                ),
                ServiceCard(
                  icon: Icons.web,
                  title: "Flutter Web App Development",
                  description:
                  "I build responsive, interactive web applications using Flutter Web and modern web technologies. My focus is on performance, cross-browser compatibility, and seamless integration with backend services like Firebase or REST APIs. This ensures a smooth, professional experience for your users on desktop and mobile browsers.",
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}


// ===== Service Card =====
class ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const ServiceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SizedBox(
        width: 220,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 40, color: Colors.tealAccent),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// ===== Projects Section with Hero-style Animation & AI Background =====
class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(); // continuous subtle movement like Hero section
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 700,
      child: Stack(
        children: [
          // Animated AI-style Background
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return CustomPaint(
                size: MediaQuery.of(context).size,
                painter: _AIPatternPainter(progress: _controller.value),
              );
            },
          ),
          // Centered Project Cards
          // ===== Projects Section with Title =====
          SectionContainer(
            title: "Projects",
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  alignment: WrapAlignment.center,
                  children: const [
                    ProjectInfoCard(
                      icon: Icons.message,
                      title: "Tiptap",
                      description:
                      "Tiptap is a restaurant engagement app focused on service transparency and customer satisfaction. Key features include: \n🔹 Google Maps Integration – discover nearby restaurants in the city.\n🔹 Restaurant & Menu Listings – full menus with dish details.\n🔹 Waiter Profiles – each restaurant’s waiter list with ratings & reviews.\n🔹 Feedback & Reviews – for restaurants, dishes, and waiters.\n🔹 Favorites – save preferred dishes & restaurants.\n🔹 Tipping System – direct waiter tipping through the app.",
                    ),
                    ProjectInfoCard(
                      icon: Icons.shopping_bag,
                      title: "Shopify AI Partner",
                      description:
                      "An AI-powered assistant for Shopify store owners that automates copywriting, social media content (Instagram, LinkedIn, Facebook), product promotions, email marketing, and cart reminders. It also generates personalized welcome messages and marketing prompts, saving time and cost for business owners while enhancing customer engagement",
                    ),
                    ProjectInfoCard(
                      icon: Icons.web,
                      title: "BiasMedia Website",
                      description:
                      "A professional agency landing page designed for BiasMedia, showcasing services in mobile app development, web solutions, and digital marketing. Built with a modern UI/UX and responsive design, the website highlights the agency’s expertise, services, and brand identity.",
                    ),
                    ProjectInfoCard(
                      icon: Icons.person,
                      title: "Portfolio Website",
                      description:
                      "A personal portfolio website built using Flutter Web, showcasing skills, projects, and contact info with an AI-inspired design.",
                    ),
                  ],
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}


// ===== Project Info Card =====
class ProjectInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const ProjectInfoCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SizedBox(
        width: 250,
        height: 500,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: Colors.indigo),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade700,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===== Skills Section with Hero-style Animation =====
class SkillsSection extends StatefulWidget {
  const SkillsSection({super.key});

  @override
  State<SkillsSection> createState() => _SkillsSectionState();
}

class _SkillsSectionState extends State<SkillsSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(); // continuous subtle movement
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400, // 👈 you can adjust this height
      child: Stack(
        children: [
          // Animated AI-style Background
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return CustomPaint(
                size: MediaQuery.of(context).size,
                painter: _AIPatternPainter(progress: _controller.value),
              );
            },
          ),
          // Section Content
          SectionContainer(
            title: "Skills",
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    "Technologies I work with",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),

                  // Wrap with skill chips
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    alignment: WrapAlignment.center,
                    children: const [
                      Chip(label: Text("Android"), backgroundColor: Colors.tealAccent),
                      Chip(label: Text("iOS"), backgroundColor: Colors.tealAccent),
                      Chip(label: Text("Flutter"), backgroundColor: Colors.tealAccent),
                      Chip(label: Text("Web"), backgroundColor: Colors.tealAccent),
                      Chip(label: Text("Firebase"), backgroundColor: Colors.tealAccent),
                      Chip(label: Text("AI/ML"), backgroundColor: Colors.tealAccent),
                      Chip(label: Text("UI/UX"), backgroundColor: Colors.tealAccent),
                      Chip(label: Text("REST APIs"), backgroundColor: Colors.tealAccent),
                      Chip(label: Text("Git/GitHub"), backgroundColor: Colors.tealAccent),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Horizontal scroll for logos
                  SizedBox(
                    height: 80,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          Image.asset("assets/android.png", height: 60),
                          const SizedBox(width: 16),
                          Image.asset("assets/ios.png", height: 60),
                          const SizedBox(width: 16),
                          // Image.asset("assets/fluuter.png", height: 60),
                          const SizedBox(width: 16),
                          Image.asset("assets/internet.png", height: 60),
                          const SizedBox(width: 16),
                          // Image.asset("assets/firebase.png", height: 60),
                          const SizedBox(width: 16),
                          Image.asset("assets/github.png", height: 60),
                          const SizedBox(width: 16),
                          Image.asset("assets/uiux.png", height: 60),
                          const SizedBox(width: 16),
                          Image.asset("assets/api.png", height: 60),
                          const SizedBox(width: 16),
                          Image.asset("assets/tech.png", height: 60),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )

        ],
      ),
    );
  }
}



// ===== Contact Section with Hero-style Animation =====
class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(); // continuous subtle movement
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildContactCard({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        color: Colors.white.withOpacity(0.9),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.indigo, size: 28),
              const SizedBox(width: 12),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      width: double.infinity,
      child: Stack(
        children: [
          // Animated AI-style Background
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return CustomPaint(
                size: MediaQuery.of(context).size,
                painter: _AIPatternPainter(progress: _controller.value),
              );
            },
          ),
          // Section Content
          SectionContainer(
            title: "Contact Us",
            child: Center(
              child: Wrap(
                spacing: 20,
                runSpacing: 16,
                alignment: WrapAlignment.center,
                children: [
                  _buildContactCard(
                    icon: Icons.email,
                    label: "Email",
                    onTap: () {
                      // TODO: Add your email launcher here
                    },
                  ),
                  _buildContactCard(
                    icon: Icons.phone,
                    label: "Contact",
                    onTap: () {
                      // TODO: Add phone dialer logic
                    },
                  ),
                  _buildContactCard(
                    icon: Icons.camera_alt,
                    label: "Instagram",
                    onTap: () {
                      // TODO: Open Instagram profile link
                    },
                  ),
                  _buildContactCard(
                    icon: Icons.business,
                    label: "LinkedIn",
                    onTap: () {
                      // TODO: Open LinkedIn profile link
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


// ===== Footer Section =====
class FooterSection extends StatefulWidget {
  const FooterSection({super.key});

  @override
  State<FooterSection> createState() => _FooterSectionState();
}

class _FooterSectionState extends State<FooterSection>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Stack(
        children: [
          // Animated AI-style Background
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return CustomPaint(
                size: MediaQuery.of(context).size,
                painter: _AIPatternPainter(progress: _controller.value),
              );
            },
          ),

          // Footer Content
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Call to Action
                  const Text(
                    "🚀 Let’s build something amazing together!",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),

                  // Social Links Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {
                          // LinkedIn link
                        },
                        icon: const Icon(Icons.linked_camera, color: Colors.cyanAccent),
                      ),
                      IconButton(
                        onPressed: () {
                          // GitHub link
                        },
                        icon: const Icon(Icons.code, color: Colors.cyanAccent),
                      ),
                      IconButton(
                        onPressed: () {
                          // Instagram link
                        },
                        icon: const Icon(Icons.camera_alt, color: Colors.cyanAccent),
                      ),
                      IconButton(
                        onPressed: () {
                          // Email action
                        },
                        icon: const Icon(Icons.email, color: Colors.cyanAccent),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Copyright
                  Text(
                    "© 2025 Sangamesh | All Rights Reserved",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}





// ===== Custom Painter for AI Background =====
class _AIPatternPainter extends CustomPainter {
  final double progress;
  _AIPatternPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final paintLine = Paint()
      ..color = Colors.white.withOpacity(0.08)
      ..strokeWidth = 1;

    final paintNode = Paint()
      ..color = Colors.cyanAccent.withOpacity(0.6)
      ..style = PaintingStyle.fill;

    final random = Random(42);

    // Draw tech lines
    for (int i = 0; i < 25; i++) {
      final x1 = (random.nextDouble() * size.width + progress * 120) % size.width;
      final y1 = random.nextDouble() * size.height;
      final x2 = (x1 + random.nextDouble() * 80) % size.width;
      final y2 = (y1 + random.nextDouble() * 80) % size.height;
      canvas.drawLine(Offset(x1, y1), Offset(x2, y2), paintLine);
    }

    // Draw moving AI "nodes"
    for (int i = 0; i < 40; i++) {
      final x = (random.nextDouble() * size.width + progress * 150) % size.width;
      final y = (random.nextDouble() * size.height + progress * 200) % size.height;
      canvas.drawCircle(Offset(x, y), 2, paintNode);
    }
  }

  @override
  bool shouldRepaint(covariant _AIPatternPainter oldDelegate) => true;
}

