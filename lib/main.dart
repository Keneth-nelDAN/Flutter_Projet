import 'package:flutter/material.dart';
import 'package:trouver_l_artiste/jeu.dart';
import 'package:trouver_l_artiste/contact.dart';
import 'package:trouver_l_artiste/infos.dart';

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Trouverlartiste(),
      routes: {
        '/jeu': (context) => const Jeu(),
        '/contact': (context) => const Contact(),
        '/infos': (context) => const Infos(),
      },
    );
  }
}

class Trouverlartiste extends StatefulWidget {
  const Trouverlartiste({super.key});

  @override
  State<Trouverlartiste> createState() => _TrouverlartisteState();
}

class _TrouverlartisteState extends State<Trouverlartiste> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: 
      Column(
        children:[
          Center(child: Text("BIENVENU(e)", style: TextStyle(color: Colors.red,  fontSize: 50),),),
          Row(
            children: [
              Container(
                color: Colors.green ,
              )
            ],
          ),
          
        ]
      ),
      appBar: AppBar(),
      
      
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
          
          // Navigation selon l'index sélectionné
          if (index == 1) {
            Navigator.pushNamed(context, '/jeu');
          } else if (index == 2) {
            Navigator.pushNamed(context, '/contact');
          } else if (index == 3) {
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


}