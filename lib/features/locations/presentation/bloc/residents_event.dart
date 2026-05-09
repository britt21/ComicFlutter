import 'package:equatable/equatable.dart';

abstract class ResidentsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetResidentsEvent extends ResidentsEvent {
  final List<String> urls;

  GetResidentsEvent(this.urls);

  @override
  List<Object?> get props => [urls];
}
