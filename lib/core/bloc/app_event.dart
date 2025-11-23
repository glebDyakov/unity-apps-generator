class AppEvent {
  const AppEvent();
}

class AppInputChangedEvent extends AppEvent {
  final String prompt;

  const AppInputChangedEvent(this.prompt);
}
