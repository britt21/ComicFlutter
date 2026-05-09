import 'package:hive/hive.dart';
import '../models/location_model.dart';

abstract class LocationLocalDataSource {
  Future<List<LocationModel>> getLastLocations();
  Future<void> cacheLocations(List<LocationModel> locationsToCache);
  Future<DateTime?> getLastUpdated();
}

class LocationLocalDataSourceImpl implements LocationLocalDataSource {
  final Box<LocationModel> locationBox;
  final Box metadataBox;

  LocationLocalDataSourceImpl({required this.locationBox, required this.metadataBox});

  @override
  Future<List<LocationModel>> getLastLocations() async {
    return locationBox.values.toList();
  }

  @override
  Future<void> cacheLocations(List<LocationModel> locationsToCache) async {
    await locationBox.clear();
    await locationBox.addAll(locationsToCache);
    await metadataBox.put('last_updated', DateTime.now());
  }

  @override
  Future<DateTime?> getLastUpdated() async {
    return metadataBox.get('last_updated') as DateTime?;
  }
}
