import 'dart:math';

import '../models/diffusion.dart';
import '../models/emission.dart';

class EmissionController {
  final List<Emission> _emissions = [];
  final Map<String, List<Diffusion>> _diffusions = {};

  void loadEmissions() {
    _emissions.clear();
    _diffusions.clear();

    const emissions = [
      Emission(
        id: 'documentaires',
        nom: 'Documentaires',
        chaine: 'Radio 4',
        cheminImage: 'assets/images/documentaires.png',
      ),
      Emission(
        id: 'tendances-mode',
        nom: 'Tendances Mode',
        chaine: 'Radio 3',
        cheminImage: 'assets/images/tendances_mode.png',
      ),
      Emission(
        id: 'enquetes-criminelles',
        nom: 'Enquêtes Criminelles',
        chaine: 'Radio 2',
        cheminImage: 'assets/images/enquetes_criminelles.png',
      ),
      Emission(
        id: 'match-de-foot',
        nom: 'Match de Foot',
        chaine: 'Radio 5',
        cheminImage: 'assets/images/match_de_foot.png',
      ),
      Emission(
        id: 'streaming-meteo',
        nom: 'Streaming Météo',
        chaine: 'Radio 1',
        cheminImage: 'assets/images/streaming_meteo.png',
      ),
      Emission(
        id: 'que-des-news',
        nom: 'Que des news',
        chaine: 'Radio 4',
        cheminImage: 'assets/images/que_des_news.png',
      ),
    ];

    _emissions.addAll(emissions);

    for (final emission in _emissions) {
      _diffusions[emission.id] = _genererDiffusions();
    }
  }

  List<Emission> getEmissions() {
    return List.unmodifiable(_emissions);
  }

  Emission onEmissionSelected(Emission emission) {
    return emission;
  }

  List<Diffusion> getDiffusions(Emission emission) {
    return List.unmodifiable(_diffusions[emission.id] ?? []);
  }

  List<Diffusion> _genererDiffusions() {
    final random = Random();
    final aujourdHui = DateTime.now();

    return List.generate(5, (index) {
      final jours = random.nextInt(270);
      final minutes = 20 + random.nextInt(101);

      return Diffusion(
        numero: index + 1,
        date: aujourdHui.subtract(Duration(days: jours)),
        duree: Duration(minutes: minutes),
      );
    });
  }
}
