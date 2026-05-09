import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/location.dart';
import '../repositories/location_repository.dart';

class GetLocations {
  final LocationRepository repository;

  GetLocations(this.repository);

  Future<Either<Failure, List<Location>>> call({
    int page = 1,
    String? name,
    String? type,
  }) async {
    return await repository.getLocations(page: page, name: name, type: type);
  }
}
