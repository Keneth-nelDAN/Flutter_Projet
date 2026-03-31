import 'dart:math';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class Artiste {
  final String nom;
  final String imagePath;

  Artiste({required this.nom, required this.imagePath});
}

class Jeu extends StatefulWidget {
  const Jeu({super.key});

  @override
  State<Jeu> createState() => _JeuState();
}

class _JeuState extends State<Jeu> {
  int _selectedIndex = 1;
  int positionCorrect = 0;
  int score = 0;
  String message = '';
  late AudioPlayer audioPlayer;
  late List<Artiste> artistes;
  late List<Artiste> artistesAffichees;
  late Artiste artisteAtrouver;

  final List<Artiste> tousLesArtistes = [
    Artiste(nom: 'The Weeknd', imagePath: 'assets/The_Weeknd.jpg'),
    Artiste(nom: 'Drake', imagePath: 'assets/Drake💎.jpeg'),
    Artiste(nom: 'Kendrick Lamar', imagePath: 'assets/Kendric_Lamar.jpeg'),
    Artiste(nom: 'Beyoncé', imagePath: 'assets/Beyonce.jpeg'),
    Artiste(nom: 'Taylor Swift', imagePath: 'assets/Taylor_Swift.jpeg'),
    Artiste(nom: 'Bruno Mars', imagePath: 'assets/Bruno_Mars.jpeg'),
    Artiste(nom: 'Ariana Grande', imagePath: 'assets/Ariana_grande.jpeg'),
    Artiste(nom: 'Ed Sheeran', imagePath: 'assets/Ed_Sheeran.jpeg'),
    Artiste(nom: 'Harry Styles', imagePath: 'assets/Harry_Styles 😍.jpeg'),
    Artiste(nom: 'Billie Eilish', imagePath: 'assets/BILLIE_EILISH.jpeg'),
    Artiste(nom: 'Dua Lipa', imagePath: 'assets/Dua_Lipa.jpeg'),
    Artiste(nom: 'Post Malone', imagePath: 'assets/Post_Malone.jpeg'),
  ];

  @override
  void initState() {
    super.initState();
    audioPlayer = AudioPlayer();
    artistes = List.from(tousLesArtistes);
    nouveauJeu();
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }

  Future<void> playVictorySound() async {
    try {
      await audioPlayer.play(AssetSource('sounds/victoire.mp3'));
    } catch (e) {
      print('Erreur lors de la lecture du son de victoire: $e');
    }
  }

  Future<void> playDefeatSound() async {
    try {
      await audioPlayer.play(AssetSource('sounds/defaite.mp3'));
    } catch (e) {
      print('Erreur lors de la lecture du son de défaite: $e');
    }
  }

  void nouveauJeu() {
    artistes.shuffle();
    artistesAffichees = artistes.take(9).toList();
    artisteAtrouver = artistesAffichees[Random().nextInt(artistesAffichees.length)];
    positionCorrect = artistesAffichees.indexOf(artisteAtrouver);
    if (mounted) {
      setState(() {
        message = '';
      });
    }
  }

  void melangerCartes() {
    artistesAffichees.shuffle();
    positionCorrect = artistesAffichees.indexOf(artisteAtrouver);
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Trouve l\'Artiste')),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Text('Score : $score', style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold)),
                if (message.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: 12, bottom: 12),
                    child: Text(
                      message,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: message == 'Bravo!' ? Colors.green : Colors.red,
                      ),
                    ),
                  ),
                SizedBox(height: 16),
                Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Trouvez : ${artisteAtrouver.nom}',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blue.shade900),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 400),
                child: Column(
                  children: [
                    Expanded(child: Row(children: [carteArtiste(position: 0), carteArtiste(position: 1), carteArtiste(position: 2)])),
                    Expanded(child: Row(children: [carteArtiste(position: 3), carteArtiste(position: 4), carteArtiste(position: 5)])),
                    Expanded(child: Row(children: [carteArtiste(position: 6), carteArtiste(position: 7), carteArtiste(position: 8)])),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
          
          // Pour naviguer dans le BottomNavigationBar
          if (index == 0) {
            // Pour aller à acceuil
            Navigator.popUntil(context, (route) => route.isFirst);
          } else if (index == 2) {
            // Pour aller à contact
            Navigator.pushNamed(context, '/contact');
          } else if (index == 3) {
            // Pour aller à infos
            Navigator.pushNamed(context, '/infos');
          }
        },
        destinations: [
          NavigationDestination(icon: Icon(Icons.home), label: "Acceuil"),
          NavigationDestination(icon: Icon(Icons.gamepad_outlined), label: "Jeu"),
          NavigationDestination(icon: Icon(Icons.contact_emergency_outlined), label: "Contact"),
          NavigationDestination(icon: Icon(Icons.info), label: "Infos"),
        ],
      ),
    );
  }

  Widget carteArtiste({required int position}) {
    final artiste = artistesAffichees[position];
    final estLeBonArtiste = position == positionCorrect;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (estLeBonArtiste) {
            setState(() {
              score += 5;
              message = 'Bravo!';
            });
            playVictorySound();
            Future.delayed(Duration(seconds: 2), () {
              if (mounted) {
                nouveauJeu();
              }
            });
          } else {
            setState(() {
              score -= 2;
              if (score < 0) score = 0;
              message = 'Erreur, veuillez réessayer';
            });
            playDefeatSound();
            melangerCartes();
          }
        },
        child: Container(
          margin: EdgeInsets.all(4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 4,
              )
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              artiste.imagePath,
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}