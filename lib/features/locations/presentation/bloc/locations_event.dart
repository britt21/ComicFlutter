import 'package:equatable/equatable.dart';

abstract class LocationsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetLocationsEvent extends LocationsEvent {
  final int page;
  final String? name;
  final String? type;
  final bool isRefresh;

  GetLocationsEvent({this.page = 1, this.name, this.type, this.isRefresh = false});

  @override
  List<Object?> get props => [page, name, type, isRefresh];
}

class LoadMoreLocationsEvent extends LocationsEvent {}
