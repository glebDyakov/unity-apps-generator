import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unity_apps_generator/core/bloc/app_event.dart';
import 'package:unity_apps_generator/core/bloc/app_state.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  AppBloc(super.initialState) {
    on<AppEvent>((event, emit) {
      if (event is AppInputChangedEvent) {
          emit(state.copyWith(prompt: event.prompt));
      }
    });
  }
}
