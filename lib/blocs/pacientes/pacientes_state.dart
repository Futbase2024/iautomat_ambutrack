part of 'pacientes_bloc.dart';

abstract class PacientesState extends Equatable {
  const PacientesState();

  @override
  List<Object?> get props => [];
}

class PacientesInitial extends PacientesState {}

class PacientesLoading extends PacientesState {}

class PacientesLoaded extends PacientesState {
  final List<Paciente> pacientes;

  const PacientesLoaded(this.pacientes);

  @override
  List<Object?> get props => [pacientes];
}

class PacientesError extends PacientesState {
  final String message;

  const PacientesError(this.message);

  @override
  List<Object?> get props => [message];
}
