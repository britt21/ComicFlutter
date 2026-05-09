import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/location.dart';

part 'location_model.g.dart';

@JsonSerializable()
@HiveType(typeId: 0)
class LocationModel extends Location {
  @HiveField(0)
  final int id;
  @HiveField(1)
  final String name;
  @HiveField(2)
  final String type;
  @HiveField(3)
  final String dimension;
  @HiveField(4)
  final List<String> residents;
  @HiveField(5)
  final String url;
  @HiveField(6)
  final DateTime created;

  const LocationModel({
    required this.id,
    required this.name,
    required this.type,
    required this.dimension,
    required this.residents,
    required this.url,
    required this.created,
  }) : super(
          id: id,
          name: name,
          type: type,
          dimension: dimension,
          residents: residents,
          url: url,
          created: created,
        );

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);

  Map<String, dynamic> toJson() => _$LocationModelToJson(this);
}
