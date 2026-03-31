import 'package:flutter/material.dart';

class Contact extends StatefulWidget {
  const Contact({super.key});

  @override
  State<Contact> createState() => _ContactState();
}

class _ContactState extends State<Contact> {
  int _selectedIndex = 2;

  @override
  Widget build(BuildContext context) {
    TextEditingController nomController = TextEditingController();
    TextEditingController prenomController = TextEditingController();
    TextEditingController mailController = TextEditingController();
    TextEditingController messageController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: Text("Contact")),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 600),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Text("Veuillez remplir se formulaire pour nous contacter", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 36),
                      Text("Nom"),
                      TextFormField(controller: nomController),
                      Text("Prénom"),
                      TextFormField(controller: prenomController),
                      Text("E-mail"),
                      TextFormField(controller: mailController),
                      Text("Message"),
                      TextFormField(controller: messageController),
                      SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          print(
                            "Formulaire\n\nNom : ${nomController.text}\nPrénom : ${prenomController.text}\nMail : ${mailController.text}\nMessage : ${messageController.text}\n",
                          );
                        },
                        child: Text("Enregistrer"),
                      ),
                    ],
                  ),
                ],
              ),
            ),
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