import 'package:equatable/equatable.dart';

class Resident extends Equatable {
  final int id;
  final String name;
  final String status;
  final String image;

  const Resident({
    required this.id,
    required this.name,
    required this.status,
    required this.image,
  });

  @override
  List<Object?> get props => [id, name, status, image];
}
