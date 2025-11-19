part of 'vehiculos_bloc.dart';

abstract class VehiculosState extends Equatable {
  const VehiculosState();

  @override
  List<Object?> get props => [];
}

class VehiculosInitial extends VehiculosState {}

class VehiculosLoading extends VehiculosState {}

class VehiculosLoaded extends VehiculosState {
  final List<Vehiculo> vehiculos;

  const VehiculosLoaded(this.vehiculos);

  @override
  List<Object?> get props => [vehiculos];
}

class VehiculosError extends VehiculosState {
  final String message;

  const VehiculosError(this.message);

  @override
  List<Object?> get props => [message];
}
