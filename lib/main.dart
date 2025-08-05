import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

void main() {
  runApp(VideApp());
}

class VideApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Le Vide',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        textTheme: Typography.whiteCupertino,
      ),
      home: ExperienceVide(),
    );
  }
}

class ExperienceVide extends StatefulWidget {
  @override
  State<ExperienceVide> createState() => _ExperienceVideState();
}

class _ExperienceVideState extends State<ExperienceVide> {
  final List<String> messages = [
    'Et si vous aviez payé pour accéder à… rien ?',
    'Aucun contenu. Aucun bruit.\nJuste vous… et le silence.',
    'Respirez.\nVous êtes ici maintenant.',
    'Bienvenue dans Le Vide.',
    'Une œuvre numérique à expérimenter seul(e).'
  ];

  int currentIndex = 0;
  AudioPlayer? _player;

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();
    _startSequence();
  }

  void _startSequence() async {
    await _player!.play(AssetSource('sounds/gong.m4a'));
    for (int i = 0; i < messages.length - 1; i++) {
      await Future.delayed(Duration(seconds: 4));
      if (!mounted) return;
      setState(() {
        currentIndex++;
      });
    }
  }

  @override
  void dispose() {
    _player?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AnimatedContainer(
        duration: Duration(seconds: 10),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.black, Color(0xFF0E1C2E)],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Text(
              messages[currentIndex],
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.w400,
                color: Colors.grey[300],
              ),
            )
                .animate()
                .fadeIn(duration: 2000.ms)
                .then()
                .slideY(begin: 0.2),
          ),
        ),
      ),
    );
  }
}


/*
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Le Vide',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        textTheme: Typography.whiteCupertino,
      ),
      home: WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatefulWidget {
  @override
  _WelcomeScreenState createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  bool paid = false;
  bool thinking = false;

  void pay() {
    setState(() => thinking = true);
    Future.delayed(Duration(seconds: 4), () {
      setState(() {
        thinking = false;
        paid = true;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: thinking
                ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(color: Colors.white),
                SizedBox(height: 20),
                Text(
                  'Réflexion en cours...\nVeuillez respirer profondément.',
                  style: TextStyle(fontSize: 18, color: Colors.grey[400]),
                  textAlign: TextAlign.center,
                ).animate().fadeIn(duration: 1000.ms),
              ],
            )
                : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (!paid) ...[
                  Text(
                    'Et si vous payiez 500 FCFA pour ne rien avoir ?',
                    style: TextStyle(
                        fontSize: 24, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(duration: 1500.ms).slideY(),
                  SizedBox(height: 20),
                  Text(
                    'Pas de contenu, pas de distractions, juste… vous.\nUne expérience unique pour ceux qui osent sortir du cadre.',
                    textAlign: TextAlign.center,
                    style:
                    TextStyle(fontSize: 16, color: Colors.grey[400]),
                  ).animate().fadeIn(
                      duration: 1000.ms, delay: 800.ms),
                  SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: pay,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: EdgeInsets.symmetric(
                          horizontal: 32, vertical: 16),
                    ),
                    child: Text('Payer 500 FCFA pour entrer'),
                  ).animate().fadeIn(
                      duration: 1000.ms, delay: 1500.ms),
                ] else ...[
                  Text(
                    'Bienvenue dans le vide.',
                    style: TextStyle(
                        fontSize: 28, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(duration: 1000.ms),
                  SizedBox(height: 20),
                  Text(
                    'Le vrai luxe, c’est le silence.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                        color: Colors.grey[400]),
                  ).animate().fadeIn(
                      duration: 1200.ms, delay: 800.ms),
                ]
              ],
            ),
          ),
        ),
      ),
    );
  }
}
*/