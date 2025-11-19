part of 'vehiculos_bloc.dart';

abstract class VehiculosEvent extends Equatable {
  const VehiculosEvent();

  @override
  List<Object?> get props => [];
}

class VehiculosLoadRequested extends VehiculosEvent {}

class VehiculoCreateRequested extends VehiculosEvent {
  final Map<String, dynamic> data;

  const VehiculoCreateRequested(this.data);

  @override
  List<Object?> get props => [data];
}

class VehiculoUpdateRequested extends VehiculosEvent {
  final String id;
  final Map<String, dynamic> data;

  const VehiculoUpdateRequested(this.id, this.data);

  @override
  List<Object?> get props => [id, data];
}

class VehiculoDeleteRequested extends VehiculosEvent {
  final String id;

  const VehiculoDeleteRequested(this.id);

  @override
  List<Object?> get props => [id];
}
