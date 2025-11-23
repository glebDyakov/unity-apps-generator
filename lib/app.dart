import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unity_apps_generator/core/bloc/app_bloc.dart';
import 'package:unity_apps_generator/core/bloc/app_state.dart';
import 'package:unity_apps_generator/features/prompt/presentation/prompt_page.dart';
import 'package:unity_apps_generator/features/result/bloc/result_bloc.dart';
import 'package:unity_apps_generator/features/result/bloc/result_state.dart';
import 'package:unity_apps_generator/features/result/presentation/result_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AppBloc(InitAppState())),
        BlocProvider(create: (context) => ResultBloc(InitResultState()))
      ],
      child: MaterialApp(
        title: 'Unity apps generator',
        theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true),
        home: PromptPage(),
        routes: {'/result': (context) => ResultPage()},
      ),
    );
  }
}
