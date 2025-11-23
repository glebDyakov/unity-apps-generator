import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unity_apps_generator/core/bloc/app_bloc.dart';
import 'package:unity_apps_generator/core/bloc/app_event.dart';
import 'package:unity_apps_generator/core/bloc/app_state.dart';
import 'package:unity_apps_generator/core/consts.dart';
import 'package:unity_apps_generator/features/result/bloc/result_bloc.dart';
import 'package:unity_apps_generator/features/result/bloc/result_event.dart';
import 'package:unity_apps_generator/features/result/presentation/result_page.dart';

class PromptPageContent extends StatelessWidget {
  const PromptPageContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: EdgeInsets.fromLTRB(
            defaultPadding, defaultPadding, defaultPadding, emptyPadding),
        child: BlocSelector<AppBloc, AppState, String>(
            selector: (state) => state.prompt,
            builder: (context, prompt) => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: defaultPadding,
                    children: [
                      TextFormField(
                        initialValue: prompt,
                        decoration: InputDecoration(
                            hintText: 'Describe what you want to see…'),
                        onChanged: (e) => context
                            .read<AppBloc>()
                            .add(AppInputChangedEvent(e)),
                      ),
                      IgnorePointer(
                          ignoring: prompt.isEmpty,
                          child: Opacity(
                              opacity: prompt.isEmpty
                                  ? disabledOpacity
                                  : defaultBtnOpacity,
                              child: ElevatedButton(
                                  onPressed: () {
                                    context
                                        .read<ResultBloc>()
                                        .add(ResultGenerationStartedEvent(prompt));
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                      builder: (ctx) => ResultPage(),
                                    ));
                                  },
                                  style: ButtonStyle(
                                      elevation: WidgetStatePropertyAll(
                                          prompt.isEmpty
                                              ? emptyElevation
                                              : null)),
                                  child: Text('Generate'))))
                    ])));
  }
}
