import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/location.dart';
import '../entities/resident.dart';

abstract class LocationRepository {
  Future<Either<Failure, List<Location>>> getLocations({int page = 1, String? name, String? type});
  Future<Either<Failure, List<Resident>>> getResidents(List<String> urls);
  Future<Either<Failure, DateTime?>> getLastUpdated();
}
