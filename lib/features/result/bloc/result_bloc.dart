import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unity_apps_generator/features/result/bloc/result_event.dart';
import 'package:unity_apps_generator/features/result/bloc/result_state.dart';
import 'package:unity_apps_generator/features/result/data/result_repo.dart';

class ResultBloc extends Bloc<ResultEvent, ResultState> {
  final _resultRepo = ResultRepo();

  ResultBloc(super.initialState) {
    on<ResultEvent>((event, emit) {
      if (event is ResultGenerationStartedEvent) {
          _generateResult(event, emit);
      } else if (event is ResultFailedEvent) {
        emit(ResultErrorState(event.error));
      } else if (event is ResultGeneratedEvent) {
        emit(ResultGeneratedState(event.result));
      }
    });
  }
  
  _generateResult(ResultGenerationStartedEvent event, emit) async {
    emit(ResultGeneratingState());
    try {
      final res = await _resultRepo.generate(event.prompt);
      add(ResultGeneratedEvent(res));
    } catch (e) {
      add(ResultFailedEvent(Exception()));
    }
  }
}
