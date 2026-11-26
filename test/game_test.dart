import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_aklimdan_tuttum/oyun_aklimdan_tuttum.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(aklimdanConfig.title.length, 33);
    expect(aklimdanConfig.tagline.length, 33);
    for (final s in aklimdanConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(aklimdanConfig.gameId, aklimdanId);
    expect(aklimdanRules.gameId, aklimdanId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(aklimdanRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: aklimdanId, optionalMechanics: aklimdanRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(aklimdanRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
