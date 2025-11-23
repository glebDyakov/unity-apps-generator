import 'package:flutter/material.dart';
import 'package:unity_apps_generator/core/consts.dart';
import 'package:unity_apps_generator/features/result/presentation/widgets/regenerate_btn.dart';

class ResultError extends StatelessWidget {
  const ResultError({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: defaultPadding),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: defaultPadding,
            children: [
              Icon(Icons.error_outline_rounded, color: errorColor),
              Text('Something went wrong', textAlign: TextAlign.center),
              RegenerateBtn(title: 'Retry'),
            ]));
  }
}
