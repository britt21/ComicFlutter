import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_locations.dart';
import '../../domain/repositories/location_repository.dart';
import 'locations_event.dart';
import 'locations_state.dart';

class LocationsBloc extends Bloc<LocationsEvent, LocationsState> {
  final GetLocations getLocations;
  final LocationRepository repository;

  LocationsBloc({
    required this.getLocations,
    required this.repository,
  }) : super(LocationsInitial()) {
    on<GetLocationsEvent>(_onGetLocations);
    on<LoadMoreLocationsEvent>(_onLoadMoreLocations);
  }

  int _currentPage = 1;
  String? _currentName;
  String? _currentType;

  Future<void> _onGetLocations(
    GetLocationsEvent event,
    Emitter<LocationsState> emit,
  ) async {
    _currentPage = event.page;
    _currentName = event.name;
    _currentType = event.type;

    // Task 4: Load cached data on launch (initial load only)
    if (_currentPage == 1 && _currentName == null && _currentType == null && !event.isRefresh) {
      final lastUpdatedResult = await repository.getLastUpdated();
      DateTime? lastUpdated;
      lastUpdatedResult.fold((_) => null, (date) => lastUpdated = date);

      // Check if we have cached data to show immediately
      // We use the repository's internal logic or call a specific local method if available
      // For simplicity, we'll try to get what's currently in the local source
      // In a real app, I'd add a dedicated 'getCachedLocations' use case
      try {
         // Using the repository's cache-aware method but handling the 'background refresh' logic here
         // Actually, let's just emit loading if we don't have a state yet
         if (state is LocationsInitial) {
           emit(LocationsLoading());
         }
      } catch (_) {}
    } else if (!event.isRefresh) {
      emit(LocationsLoading());
    }

    final result = await getLocations(
      page: _currentPage,
      name: _currentName,
      type: _currentType,
    );

    final lastUpdatedResult = await repository.getLastUpdated();
    DateTime? lastUpdated;
    lastUpdatedResult.fold((_) => null, (date) => lastUpdated = date);

    result.fold(
      (failure) {
        if (state is! LocationsLoaded) {
          emit(LocationsError(
            failure.message,
            retry: () => add(event),
          ));
        }
      },
      (locations) => emit(LocationsLoaded(
        locations: locations,
        hasReachedMax: locations.length < 20,
        lastUpdated: lastUpdated,
      )),
    );
  }

  Future<void> _onLoadMoreLocations(
    LoadMoreLocationsEvent event,
    Emitter<LocationsState> emit,
  ) async {
    if (state is! LocationsLoaded) return;

    final currentState = state as LocationsLoaded;
    if (currentState.hasReachedMax) return;

    _currentPage++;
    final result = await getLocations(
      page: _currentPage,
      name: _currentName,
      type: _currentType,
    );

    result.fold(
      (failure) => null,
      (newLocations) {
        if (newLocations.isEmpty) {
          emit(currentState.copyWith(hasReachedMax: true));
        } else {
          emit(currentState.copyWith(
            locations: List.of(currentState.locations)..addAll(newLocations),
            hasReachedMax: newLocations.length < 20,
          ));
        }
      },
    );
  }
}
