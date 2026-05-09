import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/location.dart';
import '../../domain/entities/resident.dart';
import '../../domain/repositories/location_repository.dart';
import '../datasources/location_local_data_source.dart';
import '../datasources/location_remote_data_source.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationRemoteDataSource remoteDataSource;
  final LocationLocalDataSource localDataSource;

  LocationRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<Location>>> getLocations({
    int page = 1,
    String? name,
    String? type,
  }) async {
    try {
      final remoteLocations = await remoteDataSource.getLocations(
        page: page,
        name: name,
        type: type,
      );
      if (page == 1 && name == null && type == null) {
        await localDataSource.cacheLocations(remoteLocations);
      }
      return Right(remoteLocations);
    } catch (e) {
      if (page == 1 && name == null && type == null) {
        try {
          final localLocations = await localDataSource.getLastLocations();
          if (localLocations.isNotEmpty) {
            return Right(localLocations);
          }
        } catch (_) {}
      }
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Resident>>> getResidents(List<String> urls) async {
    try {
      final residents = await remoteDataSource.getResidents(urls);
      return Right(residents);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, DateTime?>> getLastUpdated() async {
    try {
      final date = await localDataSource.getLastUpdated();
      return Right(date);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
