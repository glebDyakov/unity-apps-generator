import 'package:flutter/material.dart';
import 'package:unity_apps_generator/core/consts.dart';
import 'package:unity_apps_generator/features/result/presentation/widgets/regenerate_btn.dart';

class ResultSuccess extends StatelessWidget {
  final String imgPath;
  const ResultSuccess({required this.imgPath, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.all(defaultPadding),
        decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage(imgPath),
                fit: BoxFit.cover)),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.end,
            spacing: defaultPadding,
            children: [
              RegenerateBtn(title: 'Try another'),
              ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: Text('New prompt'))
            ]));
  }
}
