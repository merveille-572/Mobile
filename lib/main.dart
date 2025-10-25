import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Accueil")),
      // SingleChildScrollView permet de scroller si contenu trop grand
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          // une seule fois children: [...]
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: double.infinity,
              height: 100,
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(15),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.purple,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.grey,
                    blurRadius: 5,
                    offset: Offset(3, 3),
                  ),
                ],
              ),
              child: const Text(
                "Salut Merveille 💜",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),

            Container(
              color: Colors.deepPurple,
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.only(bottom: 16),
              child: const Text(
                "Bonjour Merveille",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),

            // Row avec icônes
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                Icon(Icons.star, color: Colors.orange),
                Icon(Icons.favorite, color: Colors.red),
                Icon(Icons.thumb_up, color: Colors.blue),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              "Flutter c'est amusant !",
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            // Exemple: plusieurs containers empilés
            for (int i = 1; i <= 5; i++)
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text("Item numéro $i"),
              ),
  const SizedBox(height: 20),
      ElevatedButton(onPressed: () {}, child: const Text("Bouton 1")),
      const SizedBox(height: 8),
      ElevatedButton(onPressed: () {}, child: const Text("Bouton 2")),

            const SizedBox(height: 20),
              Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    Text("Gauche"),
    Text("Centre"),
    Text("Droite"),
  ],
)

          ],
           
        ),
      




)

      );
    
  }
}
