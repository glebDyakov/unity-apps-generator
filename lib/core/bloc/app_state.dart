class AppState {
  final String prompt;

  const AppState({ required this.prompt });

  AppState copyWith({String? prompt}) {
    return AppState(prompt: prompt ?? this.prompt);
  }
}

class InitAppState extends AppState {
  const InitAppState(): super(prompt: '');
}
