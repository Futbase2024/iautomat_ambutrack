part of 'traslados_bloc.dart';

abstract class TrasladosState extends Equatable {
  const TrasladosState();

  @override
  List<Object?> get props => [];
}

class TrasladosInitial extends TrasladosState {}

class TrasladosLoading extends TrasladosState {}

class TrasladosLoaded extends TrasladosState {
  final List<Traslado> traslados;

  const TrasladosLoaded(this.traslados);

  @override
  List<Object?> get props => [traslados];
}

class TrasladosError extends TrasladosState {
  final String message;

  const TrasladosError(this.message);

  @override
  List<Object?> get props => [message];
}
