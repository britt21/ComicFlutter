import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/resident.dart';

part 'resident_model.g.dart';

@JsonSerializable()
class ResidentModel extends Resident {
  const ResidentModel({
    required super.id,
    required super.name,
    required super.status,
    required super.image,
  });

  factory ResidentModel.fromJson(Map<String, dynamic> json) =>
      _$ResidentModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResidentModelToJson(this);
}
