import 'package:bloc_test/bloc_test.dart';
import 'package:comic_flutter/core/error/failures.dart';
import 'package:comic_flutter/features/locations/domain/entities/location.dart';
import 'package:comic_flutter/features/locations/domain/usecases/get_locations.dart';
import 'package:comic_flutter/features/locations/domain/repositories/location_repository.dart';
import 'package:comic_flutter/features/locations/presentation/bloc/locations_bloc.dart';
import 'package:comic_flutter/features/locations/presentation/bloc/locations_event.dart';
import 'package:comic_flutter/features/locations/presentation/bloc/locations_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetLocations extends Mock implements GetLocations {}
class MockLocationRepository extends Mock implements LocationRepository {}

void main() {
  late LocationsBloc bloc;
  late MockGetLocations mockGetLocations;
  late MockLocationRepository mockLocationRepository;

  setUp(() {
    mockGetLocations = MockGetLocations();
    mockLocationRepository = MockLocationRepository();
    bloc = LocationsBloc(
      getLocations: mockGetLocations,
      repository: mockLocationRepository,
    );
  });

  final tLocationList = [
    Location(
      id: 1,
      name: 'Earth',
      type: 'Planet',
      dimension: 'C-137',
      residents: const [],
      url: '',
      created: DateTime.now(),
    ),
  ];

  test('initial state should be LocationsInitial', () {
    expect(bloc.state, equals(LocationsInitial()));
  });

  group('GetLocationsEvent', () {
    bloc_test<LocationsBloc, LocationsState>(
      'should emit [LocationsLoading, LocationsLoaded] when data is gotten successfully',
      build: () {
        when(() => mockGetLocations(page: any(named: 'page'), name: any(named: 'name'), type: any(named: 'type')))
            .thenAnswer((_) async => Right(tLocationList));
        when(() => mockLocationRepository.getLastUpdated())
            .thenAnswer((_) async => Right(null));
        return bloc;
      },
      act: (bloc) => bloc.add(GetLocationsEvent()),
      expect: () => [
        LocationsLoading(),
        LocationsLoaded(locations: tLocationList, hasReachedMax: true, lastUpdated: null),
      ],
    );

    bloc_test<LocationsBloc, LocationsState>(
      'should emit [LocationsLoading, LocationsError] when getting data fails',
      build: () {
        when(() => mockGetLocations(page: any(named: 'page'), name: any(named: 'name'), type: any(named: 'type')))
            .thenAnswer((_) async => const Left(ServerFailure('Server Error')));
        when(() => mockLocationRepository.getLastUpdated())
            .thenAnswer((_) async => Right(null));
        return bloc;
      },
      act: (bloc) => bloc.add(GetLocationsEvent()),
      expect: () => [
        LocationsLoading(),
        isA<LocationsError>(),
      ],
    );
  });
}
