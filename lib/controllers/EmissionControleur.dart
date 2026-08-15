import '../models/emission.dart';
import '../models/diffusion.dart';

class EmissionController {
  final List<Emission> _emissions = [];

  void loadEmissions() {
    _emissions.addAll([
      Emission(
        tagStream: 'stream1',
        imageStream: 'assets/images/image1.png',
        nomStream: 'Bienvenue sur Radio Burkina',
        chaineRadio: 'Radio Burkina',
      ),

      Emission(
        tagStream: 'stream2',
        imageStream: 'assets/images/image2.png',
        nomStream: 'Bienvenue sur Savane FM',
        chaineRadio: 'Savane FM',
      ),

      Emission(
        tagStream: 'stream3',
        imageStream: 'assets/images/image3.jpg',
        nomStream: 'Bienvenue sur Omega FM',
        chaineRadio: 'Omega FM',
      ),

      Emission(
        tagStream: 'stream4',
        imageStream: 'assets/images/image4.png',
        nomStream: 'Bienvenue sur Radio Nostalgie',
        chaineRadio: 'Radio Nostalgie',
      ),

      Emission(
        tagStream: 'stream5',
        imageStream: 'assets/images/image5.png',
        nomStream: 'Bienvenue sur Ouaga FM',
        chaineRadio: 'Ouaga FM',
      ),

      Emission(
        tagStream: 'stream6',
        imageStream: 'assets/images/image6.png',
        nomStream: 'Bienvenue sur Radio Campus',
        chaineRadio: 'Radio Campus',
      ),
    ]);
  }

  List<Emission> getEmissions() {
    return List.unmodifiable(_emissions);
  }

  Emission onEmissionSelected(Emission emission) {
    return emission;
  }

  List<Diffusion> getDiffusions() {
    return [
      Diffusion(
        nom: 'Émission du matin',
        date: '12 août 2026',
        duree: '45 min',
      ),
      Diffusion(
        nom: 'Actualités du jour',
        date: '10 août 2026',
        duree: '30 min',
      ),
      Diffusion(
        nom: 'Rendez-vous sportif',
        date: '8 août 2026',
        duree: '1 h 15 min',
      ),
      Diffusion(
        nom: 'Musique et détente',
        date: '5 août 2026',
        duree: '50 min',
      ),
    ];
  }
}
