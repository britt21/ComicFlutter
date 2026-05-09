import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_residents.dart';
import 'residents_event.dart';
import 'residents_state.dart';

class ResidentsBloc extends Bloc<ResidentsEvent, ResidentsState> {
  final GetResidents getResidents;

  ResidentsBloc({required this.getResidents}) : super(ResidentsInitial()) {
    on<GetResidentsEvent>(_onGetResidents);
  }

  Future<void> _onGetResidents(
    GetResidentsEvent event,
    Emitter<ResidentsState> emit,
  ) async {
    emit(ResidentsLoading());
    final result = await getResidents(event.urls);
    result.fold(
      (failure) => emit(ResidentsError(failure.message)),
      (residents) => emit(ResidentsLoaded(residents)),
    );
  }
}
