// ignore_for_file: unused_field, library_private_types_in_public_api

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'dart:math';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

void main() {
  runApp(EstuaireEmploiApp());
}

class EstuaireEmploiApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Estuaire Emploi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: const MaterialColor(0xFF1976D2, {
          50: const Color(0xFFE3F2FD),
          100: const Color(0xFFBBDEFB),
          200: const Color(0xFF90CAF9),
          300: const Color(0xFF64B5F6),
          400: const Color(0xFF42A5F5),
          500: const Color(0xFF2196F3),
          600: const Color(0xFF1E88E5),
          700: const Color(0xFF1976D2),
          800: const Color(0xFF1565C0),
          900: const Color(0xFF0D47A1),
        }),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1976D2),
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Color(0xFF1976D2),
          foregroundColor: Colors.white,
          systemOverlayStyle: SystemUiOverlayStyle.light,
        ),
      ),
      home: SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    ));

    _controller.forward();

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              LanguageSelectionScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1976D2),
              Color(0xFF2196F3),
            ],
          ),
        ),
        child: Center(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return FadeTransition(
                opacity: _fadeAnimation,
                child: ScaleTransition(
                  scale: _scaleAnimation,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 20,
                              offset: Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Image.asset(
                          'assets/logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 30),
                      const Text(
                        'ESTUAIRE EMPLOI',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Votre partenaire emploi au Cameroun',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class LanguageSelectionScreen extends StatefulWidget {
  @override
  _LanguageSelectionScreenState createState() =>
      _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  String selectedLanguage = 'Français';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1976D2),
              Color(0xFF2196F3),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 20,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Image.asset(
                    'assets/logo.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 50),
                const Text(
                  'Continuez en',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                const Text(
                  'Continue in',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 50),
                // Language Options
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Column(
                    children: [
                      LanguageOption(
                        language: 'Français',
                        isSelected: selectedLanguage == 'Français',
                        onTap: () {
                          setState(() {
                            selectedLanguage = 'Français';
                          });
                          Future.delayed(const Duration(milliseconds: 300), () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => OnboardingScreen(),
                              ),
                            );
                          });
                        },
                      ),
                      const SizedBox(height: 20),
                      LanguageOption(
                        language: 'English',
                        isSelected: selectedLanguage == 'English',
                        onTap: () {
                          setState(() {
                            selectedLanguage = 'English';
                          });
                          Future.delayed(const Duration(milliseconds: 300), () {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => OnboardingScreen(),
                              ),
                            );
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LanguageOption extends StatelessWidget {
  final String language;
  final bool isSelected;
  final VoidCallback onTap;

  const LanguageOption({
    Key? key,
    required this.language,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: isSelected ? Colors.transparent : Colors.white,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? const Color(0xFF1976D2) : Colors.white,
                  width: 2,
                ),
                color:
                    isSelected ? const Color(0xFF1976D2) : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      color: Colors.white,
                      size: 12,
                    )
                  : null,
            ),
            const SizedBox(width: 15),
            Text(
              language,
              style: TextStyle(
                color: isSelected ? const Color(0xFF1976D2) : Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final notifications = [
      {
        'type': 'jobseeker',
        'title': 'Bonjour TELEX FREE',
        'message':
            'Sur les cinq candidats présélectionnés quatre ont répondu favorablement',
        'date': 'Date limite le 06/08/2018',
        'color': const Color(0xFF2196F3),
      },
      {
        'type': 'youth',
        'title': 'Bonjour TELEX FREE',
        'message':
            'Estuaire Emploi organise un évènement la Fête de la Jeunesse. Une Semaine pour l\'Emploi des Jeunes durant quatre jours: Les journées du mercredi (promotion entrepreneuriat féminin), du jeudi (Formation Technique et Professionnelle), du vendredi destinée à améliorer l\'information des jeunes sur les filières de formation, l\'évolution des métiers et des qualifications, ainsi que sur la démarche de recherche d\'emploi, les stages en entreprise, les métiers et les formations ainsi que sur la demande des possibilités d\'insertion.',
        'date': '',
        'color': const Color(0xFFFF5722),
      },
      {
        'type': 'seminar',
        'title':
            'Bonjour MVENG COME CÉDRICK Estuaire Emploi organise un séminaire sur les techniques de recherche d\'emploi le Samedi 08 Septembre 2018 à l\'hôtel Mekmam',
        'message': '',
        'date': '',
        'color': const Color(0xFFFF9800),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Notifications',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: notification['color'] as Color,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: (notification['color'] as Color).withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.check_circle,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            notification['title'] as String,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if ((notification['date'] as String).isNotEmpty)
                            Text(
                              notification['date'] as String,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                if ((notification['message'] as String).isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    notification['message'] as String,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}

class PartnersScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Nos Partenaires',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Header avec Estuaire Emploi
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: const BoxDecoration(
                              color: Color(0xFF1976D2),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.business,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Estuaire',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1976D2),
                            ),
                          ),
                          const Text(
                            '4.8',
                            style: TextStyle(
                              fontSize: 8,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'Comme vous',
                    style: TextStyle(
                      fontSize: 18,
                      color: Color(0xFF1976D2),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Text(
                    'ils nous font confiance',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Grille des partenaires
            const Text(
              'Nos Partenaires de Confiance',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2),
              ),
            ),
            const SizedBox(height: 20),

            // Grille organisée
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              mainAxisSpacing: 15,
              crossAxisSpacing: 15,
              children: [
                // Première ligne
                PartnerLogo(name: 'GICAM', color: Colors.green),
                PartnerLogo(name: 'Hôpital Central Yaoundé', color: Colors.red),
                PartnerLogo(name: 'IATA', color: Colors.blue),
                PartnerLogo(name: 'Orange Cameroun', color: Colors.orange),

                // Deuxième ligne
                PartnerLogo(name: 'MTN Cameroun', color: Colors.yellow),
                PartnerLogo(name: 'Total Energies', color: Colors.red),
                PartnerLogo(name: 'Camtel', color: Colors.green),
                PartnerLogo(name: 'BGFI Bank', color: Colors.blue),

                // Troisième ligne
                PartnerLogo(name: 'Cameroon Tribune', color: Colors.green),
                PartnerLogo(name: 'SABC', color: Colors.red),
                PartnerLogo(name: 'FEICOM', color: Colors.orange),
                PartnerLogo(name: 'AXA Cameroun', color: Colors.blue),

                // Quatrième ligne
                PartnerLogo(name: 'CAMESA', color: Colors.red),
                PartnerLogo(name: 'CAMPOST', color: Colors.yellow),
                PartnerLogo(name: 'Canal+', color: Colors.black),
                PartnerLogo(name: 'Nestlé', color: Colors.red),

                // Cinquième ligne
                PartnerLogo(name: 'Brasseries du Cameroun', color: Colors.blue),
                PartnerLogo(name: 'Société Générale', color: Colors.red),
                PartnerLogo(name: 'CICAM', color: Colors.orange),
                PartnerLogo(name: 'Ecobank', color: Colors.blue),

                // Sixième ligne
                PartnerLogo(name: 'Standard Chartered', color: Colors.blue),
                PartnerLogo(name: 'UBA', color: Colors.red),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class PartnerLogo extends StatelessWidget {
  final String name;
  final Color color;

  const PartnerLogo({
    Key? key,
    required this.name,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              Icons.business,
              color: color,
              size: 20,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            name,
            style: TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController _pageController = PageController();
  int currentIndex = 0;

  List<OnboardingData> onboardingData = [
    OnboardingData(
      title: "Trouvez votre emploi idéal",
      description:
          "Découvrez des milliers d'opportunités d'emploi au Cameroun et au Gabon",
      icon: Icons.search,
    ),
    OnboardingData(
      title: "Postulez facilement",
      description: "Candidatez en quelques clics avec votre profil optimisé",
      icon: Icons.send,
    ),
    OnboardingData(
      title: "Développez vos compétences",
      description:
          "Accédez à nos formations et programmes de développement professionnel",
      icon: Icons.school,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemCount: onboardingData.length,
                itemBuilder: (context, index) {
                  return OnboardingPage(data: onboardingData[index]);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      onboardingData.length,
                      (index) => AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: currentIndex == index ? 24 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: currentIndex == index
                              ? const Color(0xFF1976D2)
                              : Colors.grey[300],
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        if (currentIndex == onboardingData.length - 1) {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                                builder: (context) => UserTypeSelection()),
                          );
                        } else {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1976D2),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 8,
                      ),
                      child: Text(
                        currentIndex == onboardingData.length - 1
                            ? 'Commencer'
                            : 'Suivant',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  if (currentIndex < onboardingData.length - 1)
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                              builder: (context) => UserTypeSelection()),
                        );
                      },
                      child: Text(
                        'Passer',
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 16,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingData {
  final String title;
  final String description;
  final IconData icon;

  OnboardingData({
    required this.title,
    required this.description,
    required this.icon,
  });
}

class OnboardingPage extends StatelessWidget {
  final OnboardingData data;

  const OnboardingPage({Key? key, required this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF2196F3), Color(0xFF1976D2)],
              ),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Icon(
              data.icon,
              size: 80,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 50),
          Text(
            data.title,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1976D2),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Text(
            data.description,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

enum UserType { jobSeeker, employer }

class UserTypeSelection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1976D2),
              Color(0xFF2196F3),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 40),
                const Text(
                  'Choisissez votre profil',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Sélectionnez le type de compte qui vous correspond',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 60),
                Expanded(
                  child: Column(
                    children: [
                      UserTypeCard(
                        title: 'Chercheur d\'emploi',
                        subtitle: 'Je recherche un emploi',
                        iconImage: 'assets/logo.png',
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(
                                userType: UserType.jobSeeker,
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      UserTypeCard(
                        title: 'Entreprise / Particulier',
                        subtitle: 'Je propose un emploi',
                        iconImage: 'assets/logo.png',
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(
                                userType: UserType.employer,
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 40),
                      // Option pour accéder directement aux informations Estuaire Emploi
                      UserTypeCard(
                        title: 'À propos d\'Estuaire Emploi',
                        subtitle: 'Découvrir notre plateforme emploi',
                        iconImage: 'assets/logo.png',
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) =>
                                  const EstuaireDetailsScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class UserTypeCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? iconImage;
  final VoidCallback onTap;

  const UserTypeCard({
    Key? key,
    required this.title,
    required this.subtitle,
    this.iconImage,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 15,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: const Color(0xFF1976D2).withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: iconImage != null
                  ? Image.asset(
                      iconImage!,
                      fit: BoxFit.contain,
                    )
                  : const Icon(
                      Icons.person_search,
                      size: 30,
                      color: Color(0xFF1976D2),
                    ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1976D2),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Color(0xFF1976D2),
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  final UserType userType;

  const LoginScreen({Key? key, required this.userType}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  void _login() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez remplir tous les champs')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => MainApp(userType: widget.userType),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1976D2),
              Color(0xFF2196F3),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(60),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 60),
                  Center(
                    child: Image.asset(
                      'assets/logo.png',
                      height: 90,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 40),
                  const Text(
                    'Connexion',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Connectez-vous pour continuer',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 30),
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      labelStyle: const TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.2),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      labelText: 'Mot de passe',
                      labelStyle: const TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.2),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                    obscureText: true,
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF1976D2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(
                              color: Color(0xFF1976D2),
                            )
                          : const Text(
                              'Se connecter',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 100),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => SignUpScreen(
                              userType: widget.userType,
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        'Pas de compte ? Inscrivez-vous',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}

class SignUpScreen extends StatefulWidget {
  final UserType userType;

  const SignUpScreen({Key? key, required this.userType}) : super(key: key);

  @override
  _SignUpScreenState createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  void _signUp() async {
    if (_nameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez remplir tous les champs')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isLoading = false;
    });

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => MainApp(userType: widget.userType),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1976D2),
              Color(0xFF2196F3),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  Center(
                    child: Image.asset(
                      'assets/logo.png',
                      height: 60,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 40),
                  const Text(
                    'Inscription',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Créez votre compte pour commencer',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 30),
                  TextField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Nom complet',
                      labelStyle: const TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.2),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      labelStyle: const TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.2),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      labelText: 'Mot de passe',
                      labelStyle: const TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: Colors.white.withOpacity(0.2),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    style: const TextStyle(color: Colors.white),
                    obscureText: true,
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _signUp,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF1976D2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(
                              color: Color(0xFF1976D2),
                            )
                          : const Text(
                              'S\'inscrire',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text(
                        'Déjà un compte ? Connectez-vous',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}

class MainApp extends StatefulWidget {
  final UserType userType;

  const MainApp({Key? key, required this.userType}) : super(key: key);

  @override
  _MainAppState createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _selectedIndex = 0;

  List<Widget> _getPages() {
    switch (widget.userType) {
      case UserType.jobSeeker:
        return [
          HomeScreen(),
          JobsScreen(),
          ProfileScreen(),
          ChatScreen(),
          MoreScreen(),
        ];
      case UserType.employer:
        return [
          EmployerHomeScreen(),
          PostJobScreen(),
          EmployerProfileScreen(),
          ChatScreen(),
          MoreScreen(),
        ];
    }
  }

  List<BottomNavigationBarItem> _getBottomNavItems() {
    switch (widget.userType) {
      case UserType.jobSeeker:
        return [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Accueil',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.search_outlined),
            activeIcon: Icon(Icons.search),
            label: 'Emplois',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profil',
          ),
          BottomNavigationBarItem(
            icon: Image.network(
              'https://cdn-icons-png.flaticon.com/512/5968/5968838.png',
              height: 24,
            ),
            activeIcon: Image.network(
              'https://cdn-icons-png.flaticon.com/512/5968/5968838.png',
              height: 24,
            ),
            label: 'Chat',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.more_horiz_outlined),
            activeIcon: Icon(Icons.more_horiz),
            label: 'Plus',
          ),
        ];
      case UserType.employer:
        return [
          const BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard),
            label: 'Tableau de bord',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.add_business_outlined),
            activeIcon: Icon(Icons.add_business),
            label: 'Publier',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.business_outlined),
            activeIcon: Icon(Icons.business),
            label: 'Entreprise',
          ),
          BottomNavigationBarItem(
            icon: Image.network(
              'https://cdn-icons-png.flaticon.com/512/5968/5968838.png',
              height: 24,
            ),
            activeIcon: Image.network(
              'https://cdn-icons-png.flaticon.com/512/5968/5968838.png',
              height: 24,
            ),
            label: 'Messages',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings),
            label: 'Paramètres',
          ),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _getPages(),
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF1976D2),
          unselectedItemColor: Colors.grey,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          elevation: 0,
          items: _getBottomNavItems(),
        ),
      ),
    );
  }
}

// Home Screen for Job Seekers
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            floating: false,
            pinned: true,
            backgroundColor: const Color(0xFF1976D2),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF1976D2),
                      Color(0xFF2196F3),
                    ],
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'assets/logo.png',
                        height: 60,
                        fit: BoxFit.contain,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Bienvenue',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        'Trouvez votre emploi idéal au Cameroun',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => NotificationsScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey[300]!),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.search, color: Colors.grey[500]),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Rechercher un emploi...',
                              hintStyle: TextStyle(
                                color: Colors.grey[500],
                                fontSize: 16,
                              ),
                              border: InputBorder.none,
                            ),
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                            ),
                            onSubmitted: (value) {
                              print('Search query: $value');
                            },
                          ),
                        ),
                        Icon(Icons.filter_list, color: Colors.grey[500]),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Actions rapides',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1976D2),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: QuickActionCard(
                          title: 'Emplois récents',
                          icon: Icons.work_outline,
                          color: const Color(0xFF1976D2),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (context) => JobsScreen()),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: QuickActionCard(
                          title: 'Formations',
                          icon: Icons.school_outlined,
                          color: const Color(0xFFFF9800),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (context) => TrainingsScreen()),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: QuickActionCard(
                          title: 'Mon profil',
                          icon: Icons.person_outline,
                          color: const Color(0xFFFF5722),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (context) => ProfileScreen()),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: QuickActionCard(
                          title: 'Nos services',
                          icon: Icons.business_center,
                          color: const Color(0xFF4CAF50),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (context) => ServicesScreen()),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: QuickActionCard(
                          title: 'Partenaires',
                          icon: Icons.business_center,
                          color: const Color(0xFF9C27B0),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (context) => PartnersScreen()),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: QuickActionCard(
                          title: 'Support',
                          icon: Icons.help_outline,
                          color: const Color(0xFF607D8B),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (context) => ChatbotScreen()),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Emplois en vedette',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1976D2),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...List.generate(
                    3,
                    (index) => GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => JobDetailsScreen(
                              title: 'Développeur Flutter',
                              company: 'TechCorp Cameroun',
                              location:
                                  index % 2 == 0 ? 'Bafoussam' : 'Yaoundé',
                              salary: '800,000 - 1,200,000 FCFA',
                              deadline: '03/07/2025',
                              peopleNeeded: 2,
                              isRemote: index == 1,
                            ),
                          ),
                        );
                      },
                      child: JobCard(
                        title: 'Développeur Flutter',
                        company: 'TechCorp Cameroun',
                        location: index % 2 == 0 ? 'Bafoussam' : 'Yaoundé',
                        salary: '800,000 - 1,200,000 FCFA',
                        deadline: '03/07/2025',
                        peopleNeeded: 2,
                        isRemote: index == 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context) => ChatbotScreen()),
          );
        },
        backgroundColor: const Color(0xFF1976D2),
        child: Image.network(
          'https://cdn-icons-png.flaticon.com/512/5968/5968838.png',
          height: 30,
          fit: BoxFit.contain,
        ),
        tooltip: 'Parler avec le Chatbot Estuaire Emploi',
      ),
    );
  }
}

class QuickActionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const QuickActionCard({
    Key? key,
    required this.title,
    required this.icon,
    required this.color,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class JobCard extends StatelessWidget {
  final String title;
  final String company;
  final String location;
  final String salary;
  final String deadline;
  final int peopleNeeded;
  final bool isRemote;

  const JobCard({
    Key? key,
    required this.title,
    required this.company,
    required this.location,
    required this.salary,
    required this.deadline,
    required this.peopleNeeded,
    this.isRemote = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1976D2),
                  ),
                ),
              ),
              if (isRemote)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2196F3).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'Télétravail',
                    style: TextStyle(
                      color: Color(0xFF2196F3),
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            company,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.location_on_outlined,
                  size: 16, color: Colors.grey[500]),
              const SizedBox(width: 4),
              Text(
                location,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[500],
                ),
              ),
              const Spacer(),
              Text(
                salary,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1976D2),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.calendar_today, size: 16, color: Colors.grey[500]),
              const SizedBox(width: 4),
              Text(
                'Date limite: $deadline',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[500],
                ),
              ),
              const Spacer(),
              Text(
                'Postes: $peopleNeeded',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[500],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => ApplicationConfirmationScreen(
                      title: title,
                      company: company,
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1976D2),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text('Postuler'),
            ),
          ),
        ],
      ),
    );
  }
}

class JobDetailsScreen extends StatelessWidget {
  final String title;
  final String company;
  final String location;
  final String salary;
  final String deadline;
  final int peopleNeeded;
  final bool isRemote;

  const JobDetailsScreen({
    Key? key,
    required this.title,
    required this.company,
    required this.location,
    required this.salary,
    required this.deadline,
    required this.peopleNeeded,
    required this.isRemote,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Estuaire Emploi',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              company,
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.location_on_outlined,
                    size: 16, color: Colors.grey[500]),
                const SizedBox(width: 4),
                Text(
                  location,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[500],
                  ),
                ),
                const Spacer(),
                Text(
                  salary,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1976D2),
                  ),
                ),
              ],
            ),
            if (isRemote)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2196F3).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'Télétravail',
                        style: TextStyle(
                          color: Color(0xFF2196F3),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.calendar_today, size: 16, color: Colors.grey[500]),
                const SizedBox(width: 4),
                Text(
                  'Date limite: $deadline',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[500],
                  ),
                ),
                const Spacer(),
                Text(
                  'Postes: $peopleNeeded',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Description du poste',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Nous recherchons un développeur Flutter expérimenté pour rejoindre notre équipe à $location. Vous serez responsable du développement et de la maintenance de nos applications mobiles, en collaborant avec des équipes multidisciplinaires pour offrir des solutions innovantes.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Exigences',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2),
              ),
            ),
            const SizedBox(height: 8),
            ...[
              '3+ ans d\'expérience en développement Flutter',
              'Maîtrise de Dart et des API REST',
              'Expérience avec Git et les méthodologies agiles',
              'Capacité à travailler en équipe'
            ].map((req) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('• ', style: TextStyle(fontSize: 14)),
                      Expanded(
                        child: Text(
                          req,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => ApplicationConfirmationScreen(
                        title: title,
                        company: company,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1976D2),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Postuler maintenant',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ApplicationConfirmationScreen extends StatelessWidget {
  final String title;
  final String company;

  const ApplicationConfirmationScreen({
    Key? key,
    required this.title,
    required this.company,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color(0xFF1976D2),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.white,
                child: Image.asset(
                  'assets/logo.png',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Mveng Côme Cédric',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'Identifiant unique n°',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),
              const Text(
                'EST20182080204',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'VOTRE CANDIDATURE À BIEN ÉTÉ ENVOYÉE',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF1976D2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Vérifiez'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Employer Screens
class EmployerHomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Estuaire Emploi',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1976D2),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => NotificationsScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tableau de bord',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: EmployerStatCard(
                    title: 'Offres publiées',
                    value: '5',
                    icon: Icons.work_outline,
                    color: const Color(0xFF1976D2),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: EmployerStatCard(
                    title: 'Candidatures',
                    value: '23',
                    icon: Icons.people_outline,
                    color: const Color(0xFF2196F3),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading:
                    const Icon(Icons.work_outline, color: Color(0xFF1976D2)),
                title: const Text('Voir les candidats'),
                subtitle: const Text('Consultez les profils des candidats'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CandidateSearchScreen(),
                    ),
                  );
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.add, color: Color(0xFF1976D2)),
                title: const Text('Publier une offre'),
                subtitle: const Text('Créer une nouvelle offre d\'emploi'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailedPostJobScreen(),
                    ),
                  );
                },
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.business, color: Color(0xFF1976D2)),
                title: const Text('Répertoire d\'entreprises'),
                subtitle: const Text('Consulter le répertoire'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const CompanyDirectoryScreen(),
                    ),
                  );
                },
              ),
            ),
            Card(
              child: ListTile(
                leading:
                    const Icon(Icons.business_center, color: Color(0xFF1976D2)),
                title: const Text('Nos Partenaires'),
                subtitle: const Text('Découvrez nos partenaires'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PartnersScreen(),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Offres Récentes',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2),
              ),
            ),
            const SizedBox(height: 16),
            JobCard(
              title: 'Développeur Full Stack',
              company: 'Votre Entreprise',
              location: 'Douala',
              salary: '1,000,000 - 1,500,000 FCFA',
              deadline: '03/07/2025',
              peopleNeeded: 1,
              isRemote: false,
            ),
            JobCard(
              title: 'Responsable Marketing',
              company: 'Votre Entreprise',
              location: 'Bafoussam',
              salary: '800,000 - 1,200,000 FCFA',
              deadline: '03/07/2025',
              peopleNeeded: 1,
              isRemote: true,
            ),
          ],
        ),
      ),
    );
  }
}

class EmployerStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const EmployerStatCard({
    Key? key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

// Detailed Post Job Screen (from first file)
class DetailedPostJobScreen extends StatefulWidget {
  const DetailedPostJobScreen({Key? key}) : super(key: key);

  @override
  _DetailedPostJobScreenState createState() => _DetailedPostJobScreenState();
}

class _DetailedPostJobScreenState extends State<DetailedPostJobScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _companyName,
      _sourceType,
      _channelType,
      _validUntil,
      _jobTitle,
      _specialty,
      _contractType,
      _numPosts,
      _hours,
      _deadline,
      _salary,
      _availability,
      _tasks,
      _jobFunction,
      _sex,
      _age,
      _experience,
      _maritalStatus,
      _drivingLicense,
      _languages,
      _educationLevel,
      _diploma,
      _phone,
      _email,
      _city,
      _postalCode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Estuaire Emploi',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'FORMULAIRE OFFRE D\'EMPLOI',
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1976D2)),
              ),
              const SizedBox(height: 16),
              const Text(
                'CARACTERISTIQUES DE L\'OFFRE',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1976D2)),
              ),
              TextFormField(
                decoration:
                    const InputDecoration(labelText: 'Nom de l\'entreprise'),
                onSaved: (value) => _companyName = value,
              ),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Type de source'),
                items: ['Interne', 'Externe'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (value) {},
                onSaved: (value) => _sourceType = value,
              ),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Type de canal'),
                items: ['Online', 'Offline'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (value) {},
                onSaved: (value) => _channelType = value,
              ),
              TextFormField(
                decoration:
                    const InputDecoration(labelText: 'Valable jusqu\'au'),
                initialValue: '03/07/2025',
                onSaved: (value) => _validUntil = value,
              ),
              const SizedBox(height: 16),
              const Text(
                'CARACTERISTIQUES DU POSTE',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1976D2)),
              ),
              TextFormField(
                decoration:
                    const InputDecoration(labelText: 'Intitulé du poste'),
                onSaved: (value) => _jobTitle = value,
              ),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Spécialité'),
                items: ['C.S.P.', 'IT', 'Finance', 'Marketing']
                    .map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (value) {},
                onSaved: (value) => _specialty = value,
              ),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      decoration:
                          const InputDecoration(labelText: 'Type de contrat'),
                      items: ['CDI', 'CDD', 'Stage'].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (value) {},
                      onSaved: (value) => _contractType = value,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      decoration:
                          const InputDecoration(labelText: 'Nb de postes'),
                      initialValue: '01',
                      onSaved: (value) => _numPosts = value,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(labelText: 'Horaires'),
                      items:
                          ['Plein temps', 'Temps partiel'].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (value) {},
                      onSaved: (value) => _hours = value,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration:
                          const InputDecoration(labelText: 'Date limite'),
                      initialValue: '03/07/2025',
                      onSaved: (value) => _deadline = value,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(labelText: 'Salaire'),
                      items: ['Négociable', 'Fixe'].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (value) {},
                      onSaved: (value) => _salary = value,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      decoration:
                          const InputDecoration(labelText: 'Disponibilité'),
                      items: ['Immédiate', 'Dans 1 mois'].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (value) {},
                      onSaved: (value) => _availability = value,
                    ),
                  ),
                ],
              ),
              TextFormField(
                decoration:
                    const InputDecoration(labelText: 'Description des tâches'),
                maxLines: 3,
                onSaved: (value) => _tasks = value,
              ),
              const SizedBox(height: 16),
              const Text(
                'CRITERES DE SELECTION',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1976D2)),
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Métier'),
                onSaved: (value) => _jobFunction = value,
              ),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(labelText: 'Sexe'),
                      items:
                          ['Homme', 'Femme', 'Indifférent'].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (value) {},
                      onSaved: (value) => _sex = value,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(labelText: 'Âge'),
                      items: ['18-25', '26-35', '36-45', '45+']
                          .map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (value) {},
                      onSaved: (value) => _age = value,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      decoration:
                          const InputDecoration(labelText: 'Expérience'),
                      items:
                          ['0-2 ans', '3-5 ans', '5+ ans'].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (value) {},
                      onSaved: (value) => _experience = value,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                          labelText: 'Situation matrimoniale'),
                      items: ['Célibataire', 'Marié', 'Indifférent']
                          .map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (value) {},
                      onSaved: (value) => _maritalStatus = value,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                          labelText: 'Permis de conduire'),
                      items: ['Oui', 'Non', 'Indifférent'].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (value) {},
                      onSaved: (value) => _drivingLicense = value,
                    ),
                  ),
                ],
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Langues'),
                onSaved: (value) => _languages = value,
              ),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Diplôme'),
                items: ['BAC', 'BAC+2', 'BAC+3', 'BAC+5'].map((String value) {
                  return DropdownMenuItem<String>(
                    value: value,
                    child: Text(value),
                  );
                }).toList(),
                onChanged: (value) {},
                onSaved: (value) => _diploma = value,
              ),
              TextFormField(
                decoration: const InputDecoration(
                    labelText: 'Niveau par rapport au BAC'),
                onSaved: (value) => _educationLevel = value,
              ),
              const SizedBox(height: 16),
              const Text(
                'ADRESSE COMPLETE',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1976D2)),
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Téléphone'),
                initialValue: '694 02 01 58 / 699 11 39 19',
                onSaved: (value) => _phone = value,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: 'E-mail'),
                onSaved: (value) => _email = value,
              ),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: const InputDecoration(labelText: 'Ville'),
                      initialValue: 'Bafoussam',
                      onSaved: (value) => _city = value,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextFormField(
                      decoration:
                          const InputDecoration(labelText: 'Code Postal'),
                      initialValue: '2310',
                      onSaved: (value) => _postalCode = value,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const JobPostConfirmationScreen(),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1976D2),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Publier'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class JobPostConfirmationScreen extends StatelessWidget {
  const JobPostConfirmationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/logo.png', height: 60),
            const SizedBox(height: 20),
            const Text(
              'Félicitations',
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1976D2)),
            ),
            const Text(
              'votre offre a bien été publiée',
              style: TextStyle(fontSize: 18, color: Color(0xFF1976D2)),
            ),
            const SizedBox(height: 20),
            const Icon(Icons.sentiment_satisfied_alt,
                size: 60, color: Color(0xFF1976D2)),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailedPostJobScreen(),
                      ),
                    );
                  },
                  child: const Text('Modifier'),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    // Verify action
                  },
                  child: const Text('Vérifier'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CandidateSearchScreen(),
                  ),
                );
              },
              child: const Text('Consulter les profils'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CompanyDirectoryScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1976D2),
                  foregroundColor: Colors.white),
              child: const Text('Répertoire d\'entreprise'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PartnersScreen(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2196F3),
                  foregroundColor: Colors.white),
              child: const Text('Nos Partenaires'),
            ),
          ],
        ),
      ),
    );
  }
}

class CandidateSearchScreen extends StatelessWidget {
  const CandidateSearchScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recherche de candidats'),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: const CircleAvatar(
                backgroundImage:
                    NetworkImage('https://via.placeholder.com/40')),
            title: const Text('MAMIAFO July'),
            subtitle: const Text('30 ans, Bilingue, 5 ans d\'expérience'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CandidateListScreen(),
                ),
              );
            },
          ),
          const ListTile(
            leading: CircleAvatar(
                backgroundImage:
                    NetworkImage('https://via.placeholder.com/40')),
            title: Text('Mike Wilson'),
            subtitle: Text('25 ans, 2 ans d\'expérience'),
          ),
          const ListTile(
            leading: CircleAvatar(
                backgroundImage:
                    NetworkImage('https://via.placeholder.com/40')),
            title: Text('Aaron Smith'),
            subtitle: Text('28 ans, 4 ans d\'expérience'),
          ),
          const ListTile(
            title: Text(
                'Patientez quelques minutes nous recherchons pour vous le(a) Sara K (Candidat(e) idéal(e)'),
            subtitle: Text('...'),
          ),
          const ListTile(
            leading: CircleAvatar(
                backgroundImage:
                    NetworkImage('https://via.placeholder.com/40')),
            title: Text('Sara Kowalski'),
            subtitle: Text('32 ans, 6 ans d\'expérience'),
          ),
        ],
      ),
    );
  }
}

class CandidateListScreen extends StatelessWidget {
  const CandidateListScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final candidates = [
      {
        'id': 'EST201820080204',
        'name': 'Infographe',
        'availability': 'Immédiate',
        'experience': '5-6 ans',
        'location': 'Bafoussam, Yaoundé'
      },
      {
        'id': 'EST201820080205',
        'name': 'Infographe',
        'availability': 'Immédiate',
        'experience': '4-5 ans',
        'location': 'Bafoussam, Douala'
      },
      {
        'id': 'EST201820080206',
        'name': 'Infographe',
        'availability': 'Immédiate',
        'experience': '3-4 ans',
        'location': 'Bafoussam, Yaoundé'
      },
      {
        'id': 'EST201820080207',
        'name': 'Infographe',
        'availability': 'Immédiate',
        'experience': '2-3 ans',
        'location': 'Douala, Libreville'
      },
      {
        'id': 'EST201820080208',
        'name': 'Infographe',
        'availability': 'Immédiate',
        'experience': '2-3 ans',
        'location': 'Yaoundé, Douala'
      },
      {
        'id': 'EST201820080209',
        'name': 'Infographe',
        'availability': 'Immédiate',
        'experience': '1-2 ans',
        'location': 'Bafoussam, Libreville'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Candidats correspondant à vos critères'),
        backgroundColor: const Color(0xFF1976D2),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {},
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(value: 'Sexe', child: Text('Sexe')),
              const PopupMenuItem<String>(value: 'Âge', child: Text('Âge')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: candidates.length,
              itemBuilder: (context, index) {
                final candidate = candidates[index];
                return ListTile(
                  leading: const CircleAvatar(
                      backgroundImage:
                          NetworkImage('https://via.placeholder.com/40')),
                  title: Text('${candidate['id']} ${candidate['name']}'),
                  subtitle: Text(candidate['location']!),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.blue,
                        radius: 10,
                        child: Text(
                            candidate['availability'] == 'Immédiate'
                                ? '✓'
                                : '✗',
                            style: const TextStyle(
                                color: Colors.white, fontSize: 12)),
                      ),
                      const SizedBox(width: 10),
                      Text(candidate['experience']!),
                      const SizedBox(width: 5),
                      IconButton(
                          icon: const Icon(Icons.check_circle,
                              color: Colors.green),
                          onPressed: () {}),
                      IconButton(
                          icon: const Icon(Icons.cancel, color: Colors.red),
                          onPressed: () {}),
                    ],
                  ),
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
                5,
                (index) => Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: ElevatedButton(
                        onPressed: () {},
                        child: Text('${index + 1}'),
                      ),
                    )),
          ),
        ],
      ),
    );
  }
}

class CompanyDirectoryScreen extends StatelessWidget {
  const CompanyDirectoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final companies = [
      {
        'name': 'Restaurant - Bar Cercle Vert',
        'location': 'Bafoussam - Carrefour IPTECH',
        'logo': 'https://via.placeholder.com/40'
      },
      {
        'name': 'AXA Assurance',
        'location': 'Yaoundé - Carrefour IPTECH',
        'logo': 'https://via.placeholder.com/40'
      },
      {
        'name': 'Orange Cameroun',
        'location': 'Douala - Boulevard de la Liberté',
        'logo': 'https://via.placeholder.com/40'
      },
      {
        'name': 'MTN Cameroun',
        'location': 'Bafoussam - Centre-ville',
        'logo': 'https://via.placeholder.com/40'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Répertoire entreprises\nOffre de services'),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: ListView.builder(
        itemCount: companies.length,
        itemBuilder: (context, index) {
          final company = companies[index];
          return Card(
            child: ListTile(
              leading: Image.network(company['logo']!),
              title: Text(company['name']!),
              subtitle: Text(company['location']!),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(icon: const Icon(Icons.phone), onPressed: () {}),
                  IconButton(icon: const Icon(Icons.email), onPressed: () {}),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// Estuaire Emploi Details Screen with Tabs
class EstuaireDetailsScreen extends StatefulWidget {
  const EstuaireDetailsScreen({Key? key}) : super(key: key);

  @override
  _EstuaireDetailsScreenState createState() => _EstuaireDetailsScreenState();
}

class _EstuaireDetailsScreenState extends State<EstuaireDetailsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Estuaire Emploi',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1976D2),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Présentation'),
            Tab(text: 'Nos Agences'),
            Tab(text: 'Nos Services'),
            Tab(text: 'Nos Formations'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          PresentationTab(),
          AgenciesTab(),
          ServicesTab(),
          FormationsTab(),
        ],
      ),
    );
  }
}

class PresentationTab extends StatelessWidget {
  const PresentationTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Présentation d\'Estuaire Emploi',
            style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2)),
          ),
          SizedBox(height: 16),
          Text(
            'Estuaire Emploi est une plateforme innovante de mise en relation entre employeurs et chercheurs d\'emploi au Cameroun et au Gabon. Basée à Bafoussam, avec des bureaux à Yaoundé, Douala et Libreville, notre mission est de faciliter l\'accès à l\'emploi et de promouvoir l\'épanouissement professionnel dans la région de l\'Afrique centrale.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          Text(
            'Nos objectifs :',
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2)),
          ),
          SizedBox(height: 8),
          Text(
            '• Accompagner les chercheurs d\'emploi dans leur recherche\n• Former les jeunes pour répondre aux besoins du marché\n• Soutenir les entreprises dans leurs projets de recrutement\n• Promouvoir l\'entrepreneuriat et l\'innovation\n• Développer les compétences digitales et techniques',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          Text(
            'Notre Vision',
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2)),
          ),
          SizedBox(height: 8),
          Text(
            'Devenir la plateforme de référence pour l\'emploi et la formation professionnelle en Afrique centrale, en connectant les talents aux opportunités et en favorisant un développement économique durable.',
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}

class AgenciesTab extends StatelessWidget {
  const AgenciesTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Text(
          'Nos Agences',
          style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1976D2)),
        ),
        SizedBox(height: 16),
        AgencyCard(
          city: 'Bafoussam (Siège)',
          address: 'Avenue des Martyrs, Bafoussam, Cameroun',
          phone: '+237 233 44 55 66',
        ),
        AgencyCard(
          city: 'Yaoundé',
          address: 'Avenue Charles de Gaulle, Yaoundé, Cameroun',
          phone: '+237 222 22 33 44',
        ),
        AgencyCard(
          city: 'Douala',
          address: 'Boulevard de la Liberté, Douala, Cameroun',
          phone: '+237 233 33 44 55',
        ),
        AgencyCard(
          city: 'Libreville',
          address: 'Boulevard Triomphal, Libreville, Gabon',
          phone: '+241 011 22 33 44',
        ),
      ],
    );
  }
}

class ServicesTab extends StatelessWidget {
  const ServicesTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Nos Services',
            style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2)),
          ),
          const SizedBox(height: 16),
          const Text(
            'Estuaire Emploi propose une gamme complète de services pour accompagner les chercheurs d\'emploi et les entreprises dans leurs démarches d\'insertion et de recrutement.',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => ServicesScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1976D2),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Voir tous nos services',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class FormationsTab extends StatelessWidget {
  const FormationsTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Nos Formations',
            style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2)),
          ),
          SizedBox(height: 16),
          Text(
            'Estuaire Emploi offre des formations adaptées aux besoins du marché du travail camerounais et gabonais. Nos programmes couvrent les domaines du digital, de l\'entrepreneuriat, des soft skills et des compétences techniques.',
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 16),
          Text(
            'Domaines de formation :',
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2)),
          ),
          SizedBox(height: 8),
          Text(
            '• Développement web et mobile\n• Marketing digital\n• Comptabilité et gestion\n• Techniques de vente\n• Leadership et management\n• Entrepreneuriat\n• Compétences informatiques de base',
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}

class AgencyCard extends StatelessWidget {
  final String city;
  final String address;
  final String phone;

  const AgencyCard({
    Key? key,
    required this.city,
    required this.address,
    required this.phone,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              city,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.location_on_outlined,
                    size: 16, color: Colors.grey[500]),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    address,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(Icons.phone_outlined, size: 16, color: Colors.grey[500]),
                const SizedBox(width: 4),
                Text(
                  phone,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ServicesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final services = [
      {
        'title': 'Placement Professionnel',
        'description': 'Mise en relation directe avec les employeurs',
        'color': const Color(0xFF1976D2),
        'details':
            'Notre service de placement professionnel met en relation les candidats qualifiés avec des entreprises recherchant des talents. Nous analysons vos compétences et votre profil pour vous proposer les opportunités les plus adaptées.',
        'participants': <Map<String, dynamic>>[]
      },
      {
        'title': 'Orientation Professionnelle',
        'description': 'Conseil et guidance de carrière',
        'color': const Color(0xFFFF9800),
        'details':
            'Nos conseillers vous accompagnent dans la définition de votre projet professionnel, l\'identification de vos compétences et la planification de votre carrière.',
        'participants': <Map<String, dynamic>>[]
      },
      {
        'title': 'Formation Continue',
        'description': 'Développement des compétences',
        'color': const Color(0xFF4CAF50),
        'details':
            'Programmes de formation adaptés aux besoins du marché, incluant les compétences digitales, techniques et transversales.',
        'participants': <Map<String, dynamic>>[]
      },
      {
        'title': 'Appui à l\'Entrepreneuriat',
        'description': 'Soutien à la création d\'entreprise',
        'color': const Color(0xFFE91E63),
        'details':
            'Accompagnement des entrepreneurs dans la création et le développement de leurs projets d\'entreprise.',
        'participants': <Map<String, dynamic>>[]
      },
      {
        'title': 'Recrutement pour Entreprises',
        'description': 'Solutions RH pour employeurs',
        'color': const Color(0xFF9C27B0),
        'details':
            'Services de recrutement complets pour les entreprises : sourcing, présélection, évaluation et accompagnement.',
        'participants': <Map<String, dynamic>>[]
      },
      {
        'title': 'Insertion des Jeunes',
        'description': 'Programmes spécialisés pour les jeunes',
        'color': const Color(0xFF00BCD4),
        'details':
            'Programmes spécifiques d\'insertion professionnelle pour les jeunes diplômés et les jeunes en situation de précarité.',
        'participants': <Map<String, dynamic>>[]
      },
      {
        'title': 'Coaching Professionnel',
        'description': 'Accompagnement personnalisé',
        'color': const Color(0xFFFF5722),
        'details':
            'Sessions de coaching individuel pour développer votre potentiel professionnel et atteindre vos objectifs de carrière.',
        'participants': <Map<String, dynamic>>[]
      },
      {
        'title': 'Bilans de Compétences',
        'description': 'Évaluation et valorisation des compétences',
        'color': const Color(0xFF607D8B),
        'details':
            'Analyse approfondie de vos compétences, expériences et potentiels pour orienter votre parcours professionnel.',
        'participants': <Map<String, dynamic>>[]
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Estuaire Emploi',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: services.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return const Padding(
              padding: EdgeInsets.only(bottom: 16),
              child: Text(
                'Nos Services',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1976D2),
                ),
              ),
            );
          }

          final service = services[index - 1];
          return GestureDetector(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => ServiceDetailScreen(
                    title: service['title'] as String,
                    description: service['description'] as String,
                    details: service['details'] as String,
                    color: service['color'] as Color,
                    participants: List<Map<String, dynamic>>.from(
                        service['participants'] as List),
                  ),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: service['color'] as Color,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: (service['color'] as Color).withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service['title'] as String,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    service['description'] as String,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class ServiceDetailScreen extends StatelessWidget {
  final String title;
  final String description;
  final String details;
  final Color color;
  final List<Map<String, dynamic>> participants;

  const ServiceDetailScreen({
    Key? key,
    required this.title,
    required this.description,
    required this.details,
    required this.color,
    required this.participants,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: color,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          // Header with color
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Service details
                  const Text(
                    'Description du service',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1976D2),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    details,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Action buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Demande envoyée avec succès')),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: color,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'Demander ce service',
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: color,
                          side: BorderSide(color: color),
                          padding: const EdgeInsets.symmetric(
                              vertical: 15, horizontal: 20),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Icon(Icons.info_outline),
                      ),
                    ],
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

class PostJobScreen extends StatefulWidget {
  @override
  _PostJobScreenState createState() => _PostJobScreenState();
}

class _PostJobScreenState extends State<PostJobScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _salaryController = TextEditingController();
  bool _isRemote = false;

  void _postJob() {
    if (_titleController.text.isEmpty ||
        _descriptionController.text.isEmpty ||
        _locationController.text.isEmpty ||
        _salaryController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez remplir tous les champs')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Offre publiée avec succès')),
    );

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Estuaire Emploi',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Publier une Offre d\'Emploi',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Titre du poste',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descriptionController,
              decoration: InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              maxLines: 5,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _locationController,
              decoration: InputDecoration(
                labelText: 'Localisation',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _salaryController,
              decoration: InputDecoration(
                labelText: 'Salaire (FCFA)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Checkbox(
                  value: _isRemote,
                  onChanged: (value) {
                    setState(() {
                      _isRemote = value ?? false;
                    });
                  },
                ),
                const Text('Télétravail'),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _postJob,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1976D2),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Publier l\'offre',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _salaryController.dispose();
    super.dispose();
  }
}

class EmployerProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Estuaire Emploi',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1976D2),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
                ),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    child: Image.asset(
                      'assets/logo.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'TechCorp Cameroun',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'Entreprise de Technologie',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  ProfileSection(
                    title: 'Informations de l\'entreprise',
                    items: [
                      ProfileItem(
                          icon: Icons.email,
                          title: 'Email',
                          value: 'contact@techcorp.cm'),
                      ProfileItem(
                          icon: Icons.phone,
                          title: 'Téléphone',
                          value: '+237 233 44 55 66'),
                      ProfileItem(
                          icon: Icons.location_on,
                          title: 'Localisation',
                          value: 'Douala, Cameroun'),
                    ],
                  ),
                  SizedBox(height: 20),
                  ProfileSection(
                    title: 'À propos',
                    items: [
                      ProfileItem(
                        icon: Icons.info_outline,
                        title: 'Description',
                        value:
                            'TechCorp est une entreprise spécialisée dans le développement de solutions technologiques innovantes.',
                      ),
                      ProfileItem(
                        icon: Icons.group,
                        title: 'Taille',
                        value: '50-100 employés',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class JobsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Estuaire Emploi',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[50],
            child: Column(
              children: [
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Titre du poste, entreprise...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Localisation',
                          prefixIcon: const Icon(Icons.location_on_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF1976D2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        icon:
                            const Icon(Icons.filter_list, color: Colors.white),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: 10,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => JobDetailsScreen(
                          title: 'Développeur Mobile ${index + 1}',
                          company: 'Entreprise ${index + 1}',
                          location: index % 3 == 0
                              ? 'Bafoussam'
                              : index % 3 == 1
                                  ? 'Yaoundé'
                                  : 'Douala',
                          salary:
                              '${(index + 5) * 100},000 - ${(index + 8) * 100},000 FCFA',
                          deadline: '03/07/2025',
                          peopleNeeded: index + 1,
                          isRemote: index % 3 == 0,
                        ),
                      ),
                    );
                  },
                  child: JobCard(
                    title: 'Développeur Mobile ${index + 1}',
                    company: 'Entreprise ${index + 1}',
                    location: index % 3 == 0
                        ? 'Bafoussam'
                        : index % 3 == 1
                            ? 'Yaoundé'
                            : 'Douala',
                    salary:
                        '${(index + 5) * 100},000 - ${(index + 8) * 100},000 FCFA',
                    deadline: '03/07/2025',
                    peopleNeeded: index + 1,
                    isRemote: index % 3 == 0,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Estuaire Emploi',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1976D2),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
                ),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.white,
                    child: Image.asset(
                      'assets/logo.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Jean Dupont',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'Développeur Mobile',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ProfileStat(title: 'Candidatures', value: '12'),
                      ProfileStat(title: 'Entretiens', value: '3'),
                      ProfileStat(title: 'Offres', value: '1'),
                    ],
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  ProfileSection(
                    title: 'Informations personnelles',
                    items: [
                      ProfileItem(
                          icon: Icons.email,
                          title: 'Email',
                          value: 'jean.dupont@email.com'),
                      ProfileItem(
                          icon: Icons.phone,
                          title: 'Téléphone',
                          value: '+237 6XX XXX XXX'),
                      ProfileItem(
                          icon: Icons.location_on,
                          title: 'Localisation',
                          value: 'Bafoussam, Cameroun'),
                    ],
                  ),
                  SizedBox(height: 20),
                  ProfileSection(
                    title: 'Documents',
                    items: [
                      ProfileItem(
                          icon: Icons.description,
                          title: 'CV',
                          value: 'cv_jean_dupont.pdf'),
                      ProfileItem(
                          icon: Icons.school,
                          title: 'Diplômes',
                          value: '3 documents'),
                      ProfileItem(
                          icon: Icons.work,
                          title: 'Certifications',
                          value: '2 documents'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileStat extends StatelessWidget {
  final String title;
  final String value;

  const ProfileStat({Key? key, required this.title, required this.value})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class ProfileSection extends StatelessWidget {
  final String title;
  final List<ProfileItem> items;

  const ProfileSection({Key? key, required this.title, required this.items})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2),
              ),
            ),
          ),
          ...items.map((item) => item).toList(),
        ],
      ),
    );
  }
}

class ProfileItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const ProfileItem({
    Key? key,
    required this.icon,
    required this.title,
    required this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.grey[200]!),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF1976D2), size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
        ],
      ),
    );
  }
}

class ChatScreen extends StatefulWidget {
  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final List<Map<String, dynamic>> _chatAdvisors = [
    {'name': 'Conseiller Emploi 1', 'unreadCount': 2},
    {'name': 'Conseiller Emploi 2', 'unreadCount': 0},
    {'name': 'Conseiller Emploi 3', 'unreadCount': 1},
    {'name': 'Conseiller Emploi 4', 'unreadCount': 0},
    {'name': 'Conseiller Emploi 5', 'unreadCount': 3},
  ];

  @override
  void initState() {
    super.initState();
    for (var advisor in _chatAdvisors) {
      advisor['isOnline'] = Random().nextBool();
      advisor['callDuration'] = Random().nextInt(6) + 5;
      advisor['startTime'] = DateTime.now();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Estuaire Emploi',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: ListView.builder(
        itemCount: _chatAdvisors.length,
        itemBuilder: (context, index) {
          final advisor = _chatAdvisors[index];
          return ChatItem(
            name: advisor['name'],
            lastMessage: 'Bonjour, comment puis-je vous aider ?',
            time: '14:30',
            unreadCount: advisor['unreadCount'],
            isOnline: advisor['isOnline'],
            callDuration: advisor['callDuration'],
            startTime: advisor['startTime'],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF1976D2),
        child:
            const Icon(Icons.message_outlined, color: Colors.white, size: 30.0),
      ),
    );
  }
}

class ChatItem extends StatelessWidget {
  final String name;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final bool isOnline;
  final int callDuration;
  final DateTime startTime;

  const ChatItem({
    Key? key,
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
    required this.isOnline,
    required this.callDuration,
    required this.startTime,
  }) : super(key: key);

  String _getRemainingTime() {
    final now = DateTime.now();
    final durationElapsed = now.difference(startTime).inMinutes;
    final remainingMinutes = callDuration - durationElapsed;
    if (remainingMinutes <= 0) return 'Appel terminé';
    return 'Restant: $remainingMinutes min';
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(
        backgroundImage: AssetImage('assets/assistant.jpg'),
        radius: 25,
      ),
      title: Row(
        children: [
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          if (isOnline)
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  _getRemainingTime(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
      subtitle: Text(
        lastMessage,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            time,
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
          if (unreadCount > 0)
            Container(
              margin: const EdgeInsets.only(top: 4),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: const Color(0xFF1976D2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                unreadCount.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class ChatbotScreen extends StatefulWidget {
  @override
  _ChatbotScreenState createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [
    {
      'sender': 'bot',
      'text':
          'Bonjour ! Je suis l\'assistant virtuel d\'Estuaire Emploi. Comment puis-je vous aider à trouver un emploi au Cameroun ou au Gabon ? Vous pouvez consulter les sections "Emplois", "Formations" ou "Nos Services" dans l\'application pour plus d\'informations.'
    }
  ];
  bool _isLoading = false;

  Future<void> _sendMessage(String message) async {
    if (message.trim().isEmpty) return;

    setState(() {
      _messages.add({'sender': 'user', 'text': message});
      _isLoading = true;
    });
    _controller.clear();

    try {
      final response = await http.post(
        Uri.parse('https://api.x.ai/v1/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization':
              'Bearer xai-MCBUscskkF68TfbLJXxjR8cFqsocskABh3MccAtyLBaNn6Ddanth2mkMreAnLtqVAuiBJzkpkGhYf5lB',
        },
        body: jsonEncode({
          'messages': [
            {
              'role': 'system',
              'content':
                  'Vous êtes un assistant d\'Estuaire Emploi, une plateforme de recherche d\'emploi et de formation basée au Cameroun (Bafoussam, Yaoundé, Douala) et au Gabon (Libreville). Fournissez des informations précises sur Estuaire Emploi, les opportunités d\'emploi au Cameroun et au Gabon, et les services de formation. Répondez en français de manière naturelle et professionnelle. Guidez les utilisateurs vers les sections pertinentes de l\'application Estuaire Emploi (comme "Emplois", "Formations", "Mon Profil", "Nos Services", "Plus"). Si une question concerne un sujet hors du contexte d\'Estuaire Emploi ou de l\'emploi au Cameroun/Gabon, réorientez poliment vers ces sujets.'
            },
            {'role': 'user', 'content': message}
          ],
          'model': 'grok-3-latest',
          'stream': false,
          'temperature': 0.7
        }),
      );

      setState(() {
        _isLoading = false;
      });

      if (response.statusCode == 200) {
        final data = jsonDecode(utf8.decode(response.bodyBytes));
        String botResponse = data['choices']?[0]['message']['content'] ??
            'Désolé, je n\'ai pas compris. Pouvez-vous reformuler ?';

        if (!botResponse.toLowerCase().contains('estuaire') &&
            !botResponse.toLowerCase().contains('cameroun') &&
            !botResponse.toLowerCase().contains('gabon')) {
          botResponse =
              'Désolé, je suis ici pour aider avec Estuaire Emploi et les opportunités d\'emploi au Cameroun et au Gabon. Essayez de poser une question sur ces sujets, ou consultez les sections "Emplois" ou "Formations" dans l\'application.';
        }

        String navigationSuggestion = '';
        if (message.toLowerCase().contains('emploi') ||
            message.toLowerCase().contains('job')) {
          navigationSuggestion =
              '\nVous pouvez consulter la section "Emplois" pour trouver des opportunités.';
        } else if (message.toLowerCase().contains('formation') ||
            message.toLowerCase().contains('apprentissage')) {
          navigationSuggestion =
              '\nDécouvrez nos programmes dans la section "Formations".';
        } else if (message.toLowerCase().contains('profil') ||
            message.toLowerCase().contains('cv')) {
          navigationSuggestion =
              '\nMettez à jour vos informations dans la section "Mon Profil".';
        } else if (message.toLowerCase().contains('service')) {
          navigationSuggestion =
              '\nConsultez nos services dans la section "Nos Services".';
        } else if (message.toLowerCase().contains('entreprise') ||
            message.toLowerCase().contains('société')) {
          navigationSuggestion =
              '\nPour plus d\'informations sur les entreprises, voir la section "Emplois" ou "Plus".';
        }

        setState(() {
          _messages.add(
              {'sender': 'bot', 'text': '$botResponse$navigationSuggestion'});
        });
      } else {
        setState(() {
          _messages.add({
            'sender': 'bot',
            'text':
                'Une erreur s\'est produite. Veuillez réessayer ou vérifier votre connexion.'
          });
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _messages.add({
          'sender': 'bot',
          'text':
              'Erreur de connexion. Assurez-vous que vous êtes connecté à Internet et réessayez.'
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Estuaire AI',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (_isLoading && index == _messages.length) {
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          vertical: 4, horizontal: 8),
                      padding: const EdgeInsets.all(12),
                      child: const CircularProgressIndicator(
                        valueColor:
                            AlwaysStoppedAnimation<Color>(Color(0xFF1976D2)),
                      ),
                    ),
                  );
                }
                final message = _messages[index];
                final isUser = message['sender'] == 'user';
                return Align(
                  alignment:
                      isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin:
                        const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color:
                          isUser ? const Color(0xFF1976D2) : Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      message['text']!,
                      style: TextStyle(
                        color: isUser ? Colors.white : Colors.black87,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    enabled: !_isLoading,
                    decoration: InputDecoration(
                      hintText: 'Posez votre question...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      filled: true,
                      fillColor: Colors.grey[100],
                    ),
                    onSubmitted: (value) => _sendMessage(value),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send, color: Color(0xFF1976D2)),
                  onPressed:
                      _isLoading ? null : () => _sendMessage(_controller.text),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class MoreScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Estuaire Emploi',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: ListView(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                MoreMenuItem(
                  icon: Icons.description_outlined,
                  title: 'Présentation',
                  subtitle: 'À propos d\'Estuaire Emploi',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (context) => PresentationScreen()),
                    );
                  },
                ),
                MoreMenuItem(
                  icon: Icons.location_city_outlined,
                  title: 'Nos Agences',
                  subtitle: 'Trouvez une agence près de chez vous',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => AgenciesScreen()),
                    );
                  },
                ),
                MoreMenuItem(
                  icon: Icons.business_center_outlined,
                  title: 'Nos Services',
                  subtitle: 'Découvrez nos services emploi',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => ServicesScreen()),
                    );
                  },
                ),
                MoreMenuItem(
                  icon: Icons.school_outlined,
                  title: 'Nos Formations',
                  subtitle: 'Formations disponibles',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (context) => TrainingsScreen()),
                    );
                  },
                ),
                MoreMenuItem(
                  icon: Icons.business_center,
                  title: 'Nos Partenaires',
                  subtitle: 'Découvrez nos partenaires de confiance',
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => PartnersScreen()),
                    );
                  },
                ),
                const Divider(),
                const MoreMenuItem(
                  icon: Icons.help_outline,
                  title: 'Aide & Support',
                  subtitle: 'Obtenez de l\'aide',
                ),
                const MoreMenuItem(
                  icon: Icons.info_outline,
                  title: 'À propos',
                  subtitle: 'Version 1.0.0',
                ),
                const MoreMenuItem(
                  icon: Icons.logout,
                  title: 'Déconnexion',
                  subtitle: 'Se déconnecter du compte',
                  isDestructive: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MoreMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isDestructive;
  final VoidCallback? onTap;

  const MoreMenuItem({
    Key? key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.isDestructive = false,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        icon,
        color: isDestructive ? Colors.red : const Color(0xFF1976D2),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: isDestructive ? Colors.red : null,
        ),
      ),
      subtitle: Text(subtitle),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Colors.grey[400],
      ),
      onTap: onTap ??
          (isDestructive
              ? () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Déconnexion'),
                      content: const Text(
                          'Êtes-vous sûr de vouloir vous déconnecter ?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('Annuler'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                            Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(
                                  builder: (context) => UserTypeSelection()),
                              (route) => false,
                            );
                          },
                          child: const Text(
                            'Déconnexion',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  );
                }
              : null),
    );
  }
}

class PresentationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Estuaire Emploi',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Présentation d\'Estuaire Emploi',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Estuaire Emploi est une plateforme innovante de mise en relation entre employeurs et chercheurs d\'emploi au Cameroun et au Gabon. Basée à Bafoussam avec des bureaux à Yaoundé, Douala et Libreville, notre mission est de faciliter l\'accès à l\'emploi et de promouvoir l\'épanouissement professionnel dans la région de l\'Afrique centrale.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Nos objectifs :',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2),
              ),
            ),
            const SizedBox(height: 8),
            ...[
              'Accompagner les chercheurs d\'emploi dans leur recherche',
              'Former les jeunes pour répondre aux besoins du marché',
              'Soutenir les entreprises dans leurs projets de recrutement',
              'Promouvoir l\'entrepreneuriat et l\'innovation',
              'Développer les compétences digitales et techniques'
            ].map((objective) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('• ', style: TextStyle(fontSize: 16)),
                      Expanded(
                        child: Text(
                          objective,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class AgenciesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Estuaire Emploi',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text(
            'Nos Agences',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1976D2),
            ),
          ),
          SizedBox(height: 16),
          AgencyCard(
            city: 'Bafoussam (Siège)',
            address: 'Avenue des Martyrs, Bafoussam, Cameroun',
            phone: '+237 233 44 55 66',
          ),
          AgencyCard(
            city: 'Yaoundé',
            address: 'Avenue Charles de Gaulle, Yaoundé, Cameroun',
            phone: '+237 222 22 33 44',
          ),
          AgencyCard(
            city: 'Douala',
            address: 'Boulevard de la Liberté, Douala, Cameroun',
            phone: '+237 233 33 44 55',
          ),
          AgencyCard(
            city: 'Libreville',
            address: 'Boulevard Triomphal, Libreville, Gabon',
            phone: '+241 011 22 33 44',
          ),
        ],
      ),
    );
  }
}

class TrainingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset(
              'assets/logo.png',
              height: 30,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 8),
            const Text(
              'Estuaire Emploi',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text(
            'Nos Formations',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1976D2),
            ),
          ),
          SizedBox(height: 16),
          TrainingCard(
            title: 'Formation en Développement Web',
            description:
                'Apprenez à créer des sites web modernes avec HTML, CSS et JavaScript.',
            duration: '3 mois',
            mode: 'Présentiel',
          ),
          TrainingCard(
            title: 'Cours de Gestion de Projet',
            description:
                'Maîtrisez les techniques de gestion de projet avec des outils comme Scrum.',
            duration: '2 mois',
            mode: 'En ligne',
          ),
          TrainingCard(
            title: 'Marketing Digital',
            description:
                'Découvrez les stratégies pour promouvoir votre marque en ligne.',
            duration: '1 mois',
            mode: 'Mixte',
          ),
          TrainingCard(
            title: 'Entrepreneuriat et Business Plan',
            description:
                'Apprenez à créer et développer votre entreprise au Cameroun.',
            duration: '2 mois',
            mode: 'Présentiel',
          ),
          SizedBox(height: 24),
          Text(
            'Formations Vidéo',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1976D2),
            ),
          ),
          SizedBox(height: 16),
          VideoTrainingCard(
            title: 'Le CV PARFAIT : 5 conseils de recruteurs 💼 ✅',
            description:
                'Avec les 5 règles d\'or que va te donner William, tu vas vite te rendre compte que réussir son CV n\'est pas si sorcier.',
            videoUrl: 'https://www.youtube.com/watch?v=smC-NaoVJ5Y',
          ),
          VideoTrainingCard(
            title: 'Apprendre les Bases du Français',
            description:
                'Un cours rapide pour maîtriser les fondamentaux de la langue française.',
            videoUrl: 'https://www.youtube.com/watch?v=2sCXhPefmz8',
          ),
          VideoTrainingCard(
            title: 'Introduction à Python',
            description:
                'Découvrez la programmation avec Python pour les débutants.',
            videoUrl: 'https://www.youtube.com/watch?v=rfscVS0vtbw',
          ),
          VideoTrainingCard(
            title: 'Anglais pour Débutants',
            description:
                'Améliorez votre anglais avec des leçons simples et interactives.',
            videoUrl: 'https://www.youtube.com/watch?v=L8p8jUZ',
          ),
        ],
      ),
    );
  }
}

class TrainingCard extends StatelessWidget {
  final String title;
  final String description;
  final String duration;
  final String mode;

  const TrainingCard({
    Key? key,
    required this.title,
    required this.description,
    required this.duration,
    required this.mode,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.access_time, size: 16, color: Colors.grey[500]),
                const SizedBox(width: 4),
                Text(
                  duration,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
                const SizedBox(width: 16),
                Icon(
                    mode == 'Présentiel'
                        ? Icons.location_on_outlined
                        : Icons.language,
                    size: 16,
                    color: Colors.grey[500]),
                const SizedBox(width: 4),
                Text(
                  mode,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class VideoTrainingCard extends StatefulWidget {
  final String title;
  final String description;
  final String videoUrl;

  const VideoTrainingCard({
    Key? key,
    required this.title,
    required this.description,
    required this.videoUrl,
  }) : super(key: key);

  @override
  _VideoTrainingCardState createState() => _VideoTrainingCardState();
}

class _VideoTrainingCardState extends State<VideoTrainingCard> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    // Extract video ID from YouTube URL
    final videoId = YoutubePlayer.convertUrlToId(widget.videoUrl);
    if (videoId != null) {
      _controller = YoutubePlayerController(
        initialVideoId: videoId,
        flags: const YoutubePlayerFlags(
          autoPlay: false,
          mute: false,
          loop: false,
        ),
      );
    } else {
      _controller = YoutubePlayerController(
        initialVideoId: 'dQw4w9WgXcQ', // Default to a safe video if invalid
        flags: const YoutubePlayerFlags(
          autoPlay: false,
          mute: false,
          loop: false,
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1976D2),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.description,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: YoutubePlayer(
                controller: _controller,
                showVideoProgressIndicator: true,
                progressIndicatorColor: const Color(0xFF1976D2),
                onReady: () {
                  // Video is ready to play
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
