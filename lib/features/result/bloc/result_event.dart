class ResultEvent {
  const ResultEvent();
}

class ResultGenerationStartedEvent extends ResultEvent {
  final String prompt;

  const ResultGenerationStartedEvent(this.prompt);
}

class ResultGeneratedEvent extends ResultEvent {
  final String result;

  const ResultGeneratedEvent(this.result);
}

class ResultFailedEvent extends ResultEvent {
  final Exception error;

  const ResultFailedEvent(this.error);
}
