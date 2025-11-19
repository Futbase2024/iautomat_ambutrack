part of 'servicios_bloc.dart';

abstract class ServiciosEvent extends Equatable {
  const ServiciosEvent();

  @override
  List<Object?> get props => [];
}

class ServiciosLoadRequested extends ServiciosEvent {}

class ServiciosLoadByUsuarioRequested extends ServiciosEvent {
  final String usuarioId;

  const ServiciosLoadByUsuarioRequested(this.usuarioId);

  @override
  List<Object?> get props => [usuarioId];
}

class ServicioCreateRequested extends ServiciosEvent {
  final Map<String, dynamic> data;

  const ServicioCreateRequested(this.data);

  @override
  List<Object?> get props => [data];
}

class ServicioUpdateRequested extends ServiciosEvent {
  final String id;
  final Map<String, dynamic> data;

  const ServicioUpdateRequested(this.id, this.data);

  @override
  List<Object?> get props => [id, data];
}

class ServicioDeleteRequested extends ServiciosEvent {
  final String id;

  const ServicioDeleteRequested(this.id);

  @override
  List<Object?> get props => [id];
}
