part of 'pacientes_bloc.dart';

abstract class PacientesEvent extends Equatable {
  const PacientesEvent();

  @override
  List<Object?> get props => [];
}

class PacientesLoadRequested extends PacientesEvent {}

class PacienteCreateRequested extends PacientesEvent {
  final Map<String, dynamic> data;

  const PacienteCreateRequested(this.data);

  @override
  List<Object?> get props => [data];
}

class PacienteUpdateRequested extends PacientesEvent {
  final String id;
  final Map<String, dynamic> data;

  const PacienteUpdateRequested(this.id, this.data);

  @override
  List<Object?> get props => [id, data];
}

class PacienteDeleteRequested extends PacientesEvent {
  final String id;

  const PacienteDeleteRequested(this.id);

  @override
  List<Object?> get props => [id];
}

class PacientesSearchRequested extends PacientesEvent {
  final String query;

  const PacientesSearchRequested(this.query);

  @override
  List<Object?> get props => [query];
}
