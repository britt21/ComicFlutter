import 'package:dio/dio.dart';
import '../models/location_model.dart';
import '../models/resident_model.dart';

abstract class LocationRemoteDataSource {
  Future<List<LocationModel>> getLocations({int page = 1, String? name, String? type});
  Future<List<ResidentModel>> getResidents(List<String> urls);
}

class LocationRemoteDataSourceImpl implements LocationRemoteDataSource {
  final Dio dio;

  LocationRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<LocationModel>> getLocations({int page = 1, String? name, String? type}) async {
    final response = await dio.get(
      'https://rickandmortyapi.com/api/location',
      queryParameters: {
        'page': page,
        if (name != null) 'name': name,
        if (type != null) 'type': type,
      },
    );

    final List results = response.data['results'];
    return results.map((json) => LocationModel.fromJson(json)).toList();
  }

  @override
  Future<List<ResidentModel>> getResidents(List<String> urls) async {
    final List<ResidentModel> residents = [];
    // Only fetch first 6 residents as per requirement
    final limitedUrls = urls.take(6).toList();
    
    for (var url in limitedUrls) {
      final response = await dio.get(url);
      residents.add(ResidentModel.fromJson(response.data));
    }
    return residents;
  }
}
