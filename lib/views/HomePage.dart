import 'package:flutter/material.dart';

import '../controllers/EmissionControleur.dart';
import '../models/emission.dart';
import 'DetailPage.dart';
import 'GrilleEmissions.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final EmissionController controller = EmissionController();

  @override
  void initState() {
    super.initState();

    controller.loadEmissions();
  }

  void _onEmissionTapped(Emission emission) {
    final selectedEmission = controller.onEmissionSelected(emission);

    final diffusions = controller.getDiffusions();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            DetailPage(emission: selectedEmission, diffusions: diffusions),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final emissions = controller.getEmissions();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        leading: IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        title: const Text('Vos émissions en streaming'),
        actions: [IconButton(icon: const Icon(Icons.list), onPressed: () {})],
      ),

      body: Center(
        child: GrilleEmissions(emissions: emissions, onTap: _onEmissionTapped),
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}
