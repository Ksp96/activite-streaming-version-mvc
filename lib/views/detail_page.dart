import 'package:flutter/material.dart';

import '../models/diffusion.dart';
import '../models/emission.dart';

class DetailPage extends StatelessWidget {
  final Emission emission;
  final List<Diffusion> diffusions;

  const DetailPage({
    super.key,
    required this.emission,
    required this.diffusions,
  });

  String _dateLisible(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
  }

  String _dureeLisible(Duration duree) {
    return '${duree.inMinutes} min';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.favorite),
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: Column(
        children: [
          Hero(
            tag: emission.id,
            child: Image.asset(
              emission.cheminImage,
              width: double.infinity,
              height: 290,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            width: double.infinity,
            color: Colors.deepPurple,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  emission.nom,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  emission.chaine,
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: diffusions.length,
              itemBuilder: (context, index) {
                final diffusion = diffusions[index];

                return ListTile(
                  leading: const Icon(Icons.volume_up),
                  title: Text('Diffusion ${diffusion.numero}'),
                  subtitle: Text(
                    'Date: ${_dateLisible(diffusion.date)} • '
                    'Durée: ${_dureeLisible(diffusion.duree)}',
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
