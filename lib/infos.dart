import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Infos extends StatefulWidget {
  const Infos({super.key});

  @override
  State<Infos> createState() => _InfosState();
}

class _InfosState extends State<Infos> {
  int _selectedIndex = 3;

  void _openWebsite() async {
    final Uri url = Uri.parse("https://rab-tech.com");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("A propos")),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Jeu: Trouver l'artiste", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              SizedBox(height: 16),
              Text("Ce jeu est réalisé dans le cadre de notre projet de fin de module pour le Langage Flutter"),
              SizedBox(height: 40),
              Text("Les réalisateurs", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Réalisateur 1
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey.shade300,
                            ),
                            child: Icon(Icons.person, size: 50, color: const Color.fromARGB(255, 47, 45, 128)),
                          ),
                          SizedBox(height: 12),
                          Text("DANNON Mahugnon Nellys Keneth", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          Text("Etudiant en Systèmes Informatiques et Logiciels en deuxième année à l'Université Africaine de Technologie et de Management GASA-Formation (UATM GASA-Formation)", textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
                  // Réalisateur 2
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey.shade300,
                            ),
                            child: Icon(Icons.person, size: 50, color: const Color.fromARGB(255, 0, 0, 0)),
                          ),
                          SizedBox(height: 12),
                          Text("MONLANDJO Géraldo", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          Text("Etudiant en Systèmes Informatiques et Logiciels en deuxième année à l'Université Africaine de Technologie et de Management GASA-Formation (UATM GASA-Formation)", textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
                  // Réalisateur 3
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.grey.shade300,
                            ),
                            child: Icon(Icons.person, size: 50, color: Colors.grey.shade600),
                          ),
                          SizedBox(height: 12),
                          Text("SOGNON Emile", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          Text("Etudiant en Systèmes Informatiques et Logiciels en deuxième année à l'Université Africaine de Technologie et de Management GASA-Formation (UATM GASA-Formation)", textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
          
          // Navigation selon l'index sélectionné
          if (index == 0) {
            Navigator.popUntil(context, (route) => route.isFirst);
          } else if (index == 1) {
            Navigator.pushNamed(context, '/jeu');
          } else if (index == 2) {
            Navigator.pushNamed(context, '/contact');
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
}