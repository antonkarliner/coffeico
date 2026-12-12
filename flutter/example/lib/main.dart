import 'package:coffeico_plus/coffeico_plus.dart';
import 'package:flutter/material.dart';

void main() => runApp(const CoffeicoExample());

class CoffeicoExample extends StatelessWidget {
  const CoffeicoExample({super.key});

  static const _icons = <(String, IconData)>[
    ('AeroPress', Coffeico.aeropress),
    ('Hario V60', Coffeico.hario_v60),
    ('Coffee bag', Coffeico.bag_with_bean),
    ('Weber Workshops bird', Coffeico.weber_workshops_bird),
    ('CAFEC flower', Coffeico.cafec_flower),
    ('Cupping bowl', Coffeico.cupping_bowl),
    ('Fellow Stagg', Coffeico.fellow_stagg),
    ('Hand grinder', Coffeico.hand_grinder),
    ('Gooseneck kettle', Coffeico.gooseneck_kettle),
    ('Coffee scale', Coffeico.coffee_scale),
    ('Coffee server', Coffeico.coffee_server),
    ('Paper filter', Coffeico.paper_filter),
    ('Wave filter', Coffeico.wave_filter),
    ('Refractometer', Coffeico.refractometer),
    ('Coffee cherry', Coffeico.coffee_cherry),
    ('Coffee branch', Coffeico.coffee_branch),
    ('Coffee farm', Coffeico.coffee_farm),
    ('Roast date', Coffeico.roast_date),
    ('Frozen beans', Coffeico.frozen_beans),
    ('Decaf', Coffeico.decaf),
    ('Washed', Coffeico.process_washed),
    ('Natural', Coffeico.process_natural),
    ('Honey', Coffeico.process_honey),
    ('Anaerobic', Coffeico.process_anaerobic),
    ('Wet-hulled', Coffeico.process_wet_hulled),
    ('Drying bed', Coffeico.drying_bed),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Coffeico Plus')),
        body: GridView.extent(
          maxCrossAxisExtent: 180,
          padding: const EdgeInsets.all(24),
          children: [
            for (final (label, icon) in _icons)
              Semantics(
                label: label,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, size: 48),
                    const SizedBox(height: 12),
                    Text(label, textAlign: TextAlign.center),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
