import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unity_apps_generator/core/bloc/app_bloc.dart';
import 'package:unity_apps_generator/core/bloc/app_state.dart';
import 'package:unity_apps_generator/features/result/bloc/result_bloc.dart';
import 'package:unity_apps_generator/features/result/bloc/result_event.dart';

class RegenerateBtn extends StatelessWidget {
  final String title;

  const RegenerateBtn({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AppBloc, AppState, String>(
        selector: (state) => state.prompt,
        builder: (context, prompt) => ElevatedButton(
            onPressed: () => context
                .read<ResultBloc>()
                .add(ResultGenerationStartedEvent(prompt)),
            child: Text(title)));
  }
}
