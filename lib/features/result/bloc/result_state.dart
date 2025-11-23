class ResultState {
  var isLoading = true;
  Exception? error;
  String? result;

  ResultState();
}

class InitResultState extends ResultState {
  InitResultState();
}

class ResultGeneratingState extends ResultState {
  ResultGeneratingState() {
    isLoading = true;
    result = null;
    error = null;
  }
}

class ResultErrorState extends ResultState {
  ResultErrorState(e) {
    error = e;
    isLoading = false;
  }
}

class ResultGeneratedState extends ResultState {
  ResultGeneratedState(String result) {
    this.result = result;
    isLoading = false;
    error = null;
  }
}
