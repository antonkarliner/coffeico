import 'package:coffeico_plus/coffeico.dart' as compatibility;
import 'package:coffeico_plus/coffeico_plus.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const icons = <IconData>[
    Coffeico.aeropress,
    Coffeico.chemex,
    Coffeico.clever_dripper,
    Coffeico.french_press,
    Coffeico.hario_v60,
    Coffeico.kalita_wave,
    Coffeico.origami,
    Coffeico.wilfa_svart,
    Coffeico.bean,
    Coffeico.coffee_maker,
    Coffeico.portafilter,
    Coffeico.bag,
    Coffeico.bag_with_bean,
    Coffeico.hario_switch,
    Coffeico.melita_cone,
    Coffeico.bee_house_dripper,
    Coffeico.phin_filter,
    Coffeico.neapolitan_flip_pot,
    Coffeico.moka_pot,
    Coffeico.siphon_brewer,
    Coffeico.cezve,
    Coffeico.tricolate,
    Coffeico.pulsar,
    Coffeico.ufo_dripper,
    Coffeico.orea_brewer,
    Coffeico.april_brewer,
    Coffeico.ceado_hoop_brewer,
    Coffeico.oxo_rapid_brewer,
    Coffeico.timermore_b75,
    Coffeico.espro_bloom,
    Coffeico.menu,
    Coffeico.weber_workshops_bird,
    Coffeico.cafec_flower,
    Coffeico.cupping_bowl,
    Coffeico.fellow_stagg,
    Coffeico.hand_grinder,
    Coffeico.gooseneck_kettle,
    Coffeico.coffee_scale,
    Coffeico.coffee_server,
    Coffeico.paper_filter,
    Coffeico.wave_filter,
    Coffeico.refractometer,
    Coffeico.coffee_cherry,
    Coffeico.coffee_branch,
    Coffeico.coffee_farm,
    Coffeico.roast_date,
    Coffeico.frozen_beans,
    Coffeico.decaf,
    Coffeico.process_washed,
    Coffeico.process_natural,
    Coffeico.process_honey,
    Coffeico.process_anaerobic,
    Coffeico.process_wet_hulled,
    Coffeico.drying_bed,
  ];

  test('exports all stable codepoints in order', () {
    expect(icons, hasLength(54));
    expect(
      icons.map((icon) => icon.codePoint),
      orderedEquals(List<int>.generate(54, (index) => 0xf101 + index)),
    );
    expect(icons.map((icon) => icon.codePoint).toSet(), hasLength(54));
  });

  test('uses the renamed package font asset', () {
    for (final icon in icons) {
      expect(icon.fontFamily, 'Coffeico');
      expect(icon.fontPackage, 'coffeico_plus');
    }
  });

  test('keeps representative historic and new assignments', () {
    expect(Coffeico.aeropress.codePoint, 0xf101);
    expect(Coffeico.menu.codePoint, 0xf11f);
    expect(Coffeico.weber_workshops_bird.codePoint, 0xf120);
    expect(Coffeico.cafec_flower.codePoint, 0xf121);
    expect(Coffeico.cupping_bowl.codePoint, 0xf122);
    expect(Coffeico.fellow_stagg.codePoint, 0xf123);
    expect(Coffeico.hand_grinder.codePoint, 0xf124);
    expect(Coffeico.coffee_scale.codePoint, 0xf126);
    expect(Coffeico.drying_bed.codePoint, 0xf136);
  });

  test('retains the original library filename as a compatibility export', () {
    expect(compatibility.Coffeico.aeropress, Coffeico.aeropress);
    expect(compatibility.Coffeico.process_honey, Coffeico.process_honey);
  });
}
