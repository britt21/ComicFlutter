import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'features/locations/data/datasources/location_local_data_source.dart';
import 'features/locations/data/datasources/location_remote_data_source.dart';
import 'features/locations/data/models/location_model.dart';
import 'features/locations/data/repositories/location_repository_impl.dart';
import 'features/locations/domain/repositories/location_repository.dart';
import 'features/locations/domain/usecases/get_locations.dart';
import 'features/locations/domain/usecases/get_residents.dart';
import 'features/locations/presentation/bloc/locations_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // BLoC
  sl.registerFactory(() => LocationsBloc(
        getLocations: sl(),
        repository: sl(),
      ));

  // Use cases
  sl.registerLazySingleton(() => GetLocations(sl()));
  sl.registerLazySingleton(() => GetResidents(sl()));

  // Repository
  sl.registerLazySingleton<LocationRepository>(
    () => LocationRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  // Data sources
  sl.registerLazySingleton<LocationRemoteDataSource>(
    () => LocationRemoteDataSourceImpl(dio: sl()),
  );

  sl.registerLazySingleton<LocationLocalDataSource>(
    () => LocationLocalDataSourceImpl(
      locationBox: sl(),
      metadataBox: sl(),
    ),
  );

  // External
  final locationBox = await Hive.openBox<LocationModel>('locations');
  final metadataBox = await Hive.openBox('metadata');
  
  sl.registerLazySingleton(() => locationBox);
  sl.registerLazySingleton(() => metadataBox);
  sl.registerLazySingleton(() => Dio());
}
