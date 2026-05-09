import 'package:equatable/equatable.dart';
import '../../domain/entities/resident.dart';

abstract class ResidentsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ResidentsInitial extends ResidentsState {}

class ResidentsLoading extends ResidentsState {}

class ResidentsLoaded extends ResidentsState {
  final List<Resident> residents;

  ResidentsLoaded(this.residents);

  @override
  List<Object?> get props => [residents];
}

class ResidentsError extends ResidentsState {
  final String message;

  ResidentsError(this.message);

  @override
  List<Object?> get props => [message];
}
