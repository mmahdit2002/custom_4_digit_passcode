import 'package:bloc/bloc.dart';

enum ErrorEvent { FetchDataLoading, FetchDataSuccess, FetchDataError }

class FetchesDataBloc extends Bloc<ErrorEvent, String> {
  FetchesDataBloc(String initialState) : super(initialState) {
    on<ErrorEvent>((event, emit) {
      switch (event) {
        case ErrorEvent.FetchDataLoading:
          emit('Loading...');
          break;
        case ErrorEvent.FetchDataSuccess:
          emit('Data fetched successfully!');
          break;
        case ErrorEvent.FetchDataError:
          emit('An error occurred while fetching data.');
          break;
      }
    });
  }
}
