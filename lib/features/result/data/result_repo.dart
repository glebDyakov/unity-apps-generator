import 'dart:math';

import 'package:unity_apps_generator/core/consts.dart';

class ResultRepo {
  final int loadingSecondsDelay = 2;

  Future<String> generate(String prompt) async {
    await Future.delayed(Duration(seconds: loadingSecondsDelay));
    final rng = Random();
    final percent = rng.nextInt(maxPercent);
    if (percent < maxPercent / 2) {
      throw Exception();
    }
    return 'assets/img/result.jpeg';
  }
}
