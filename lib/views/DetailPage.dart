import 'package:flutter/material.dart';

import '../models/emission.dart';
import '../models/diffusion.dart';

class DetailPage extends StatelessWidget {
  final Emission emission;
  final List<Diffusion> diffusions;

  const DetailPage({
    super.key,
    required this.emission,
    required this.diffusions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // IMAGE DE FOND AVEC HERO
          Hero(
            tag: emission.tagStream,
            child: SizedBox(
              width: double.infinity,
              height: 300,
              child: Image.asset(emission.imageStream, fit: BoxFit.cover),
            ),
          ),

          // BOUTON RETOUR
          SafeArea(
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),

          // CONTENU DE LA PAGE
          DraggableScrollableSheet(
            initialChildSize: 0.65,
            minChildSize: 0.65,
            maxChildSize: 0.9,
            builder: (context, scrollController) {
              return Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: ListView(
                  controller: scrollController,
                  children: [
                    // NOM DE L'EMISSION
                    Text(
                      emission.nomStream,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // CHAINE RADIO
                    Text(
                      emission.chaineRadio,
                      style: const TextStyle(fontSize: 18, color: Colors.grey),
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      'Diffusions récentes',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: diffusions.length,
                      itemBuilder: (context, index) {
                        final diffusion = diffusions[index];

                        return ListTile(
                          leading: const Icon(
                            Icons.volume_up,
                            color: Colors.amber,
                          ),
                          title: Text(diffusion.nom),
                          subtitle: Text(
                            '${diffusion.date} • ${diffusion.duree}',
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
