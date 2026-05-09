import 'package:equatable/equatable.dart';
import '../../domain/entities/location.dart';

abstract class LocationsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class LocationsInitial extends LocationsState {}

class LocationsLoading extends LocationsState {}

class LocationsLoaded extends LocationsState {
  final List<Location> locations;
  final bool hasReachedMax;
  final DateTime? lastUpdated;

  LocationsLoaded({
    required this.locations,
    this.hasReachedMax = false,
    this.lastUpdated,
  });

  LocationsLoaded copyWith({
    List<Location>? locations,
    bool? hasReachedMax,
    DateTime? lastUpdated,
  }) {
    return LocationsLoaded(
      locations: locations ?? this.locations,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }

  @override
  List<Object?> get props => [locations, hasReachedMax, lastUpdated];
}

class LocationsError extends LocationsState {
  final String message;
  final Function? retry;

  LocationsError(this.message, {this.retry});

  @override
  List<Object?> get props => [message];
}
