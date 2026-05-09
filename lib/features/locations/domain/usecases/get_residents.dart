import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/resident.dart';
import '../repositories/location_repository.dart';

class GetResidents {
  final LocationRepository repository;

  GetResidents(this.repository);

  Future<Either<Failure, List<Resident>>> call(List<String> urls) async {
    return await repository.getResidents(urls);
  }
}
