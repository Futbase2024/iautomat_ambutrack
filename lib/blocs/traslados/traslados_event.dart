part of 'traslados_bloc.dart';

abstract class TrasladosEvent extends Equatable {
  const TrasladosEvent();

  @override
  List<Object?> get props => [];
}

class TrasladosLoadRequested extends TrasladosEvent {}

class TrasladosLoadByUsuarioRequested extends TrasladosEvent {
  final String usuarioId;

  const TrasladosLoadByUsuarioRequested(this.usuarioId);

  @override
  List<Object?> get props => [usuarioId];
}

class TrasladoCreateRequested extends TrasladosEvent {
  final Map<String, dynamic> data;

  const TrasladoCreateRequested(this.data);

  @override
  List<Object?> get props => [data];
}

class TrasladoUpdateRequested extends TrasladosEvent {
  final String id;
  final Map<String, dynamic> data;

  const TrasladoUpdateRequested(this.id, this.data);

  @override
  List<Object?> get props => [id, data];
}

class TrasladoDeleteRequested extends TrasladosEvent {
  final String id;

  const TrasladoDeleteRequested(this.id);

  @override
  List<Object?> get props => [id];
}
