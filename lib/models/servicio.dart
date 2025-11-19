import 'package:equatable/equatable.dart';

enum ServicioEstado {
  pendiente,
  enCurso,
  completado,
  cancelado;

  String get displayName {
    switch (this) {
      case ServicioEstado.pendiente:
        return 'Pendiente';
      case ServicioEstado.enCurso:
        return 'En Curso';
      case ServicioEstado.completado:
        return 'Completado';
      case ServicioEstado.cancelado:
        return 'Cancelado';
    }
  }

  static ServicioEstado fromString(String value) {
    return ServicioEstado.values.firstWhere(
      (e) => e.name.toLowerCase() == value.toLowerCase().replaceAll('_', ''),
      orElse: () => ServicioEstado.pendiente,
    );
  }
}

enum TipoServicio {
  urgencia,
  programado,
  traslado,
  evento;

  String get displayName {
    switch (this) {
      case TipoServicio.urgencia:
        return 'Urgencia';
      case TipoServicio.programado:
        return 'Programado';
      case TipoServicio.traslado:
        return 'Traslado';
      case TipoServicio.evento:
        return 'Evento';
    }
  }

  static TipoServicio fromString(String value) {
    return TipoServicio.values.firstWhere(
      (e) => e.name.toLowerCase() == value.toLowerCase(),
      orElse: () => TipoServicio.programado,
    );
  }
}

class Servicio extends Equatable {
  final String id;
  final TipoServicio tipoServicio;
  final String? descripcion;
  final DateTime fechaHora;
  final String direccion;
  final ServicioEstado estado;
  final String? vehiculoId;
  final String? conductorId;
  final String? sanitarioId;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Servicio({
    required this.id,
    required this.tipoServicio,
    this.descripcion,
    required this.fechaHora,
    required this.direccion,
    required this.estado,
    this.vehiculoId,
    this.conductorId,
    this.sanitarioId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Servicio.fromJson(Map<String, dynamic> json) {
    return Servicio(
      id: json['id'] as String,
      tipoServicio: TipoServicio.fromString(json['tipo_servicio'] as String),
      descripcion: json['descripcion'] as String?,
      fechaHora: DateTime.parse(json['fecha_hora'] as String),
      direccion: json['direccion'] as String,
      estado: ServicioEstado.fromString(json['estado'] as String),
      vehiculoId: json['vehiculo_id'] as String?,
      conductorId: json['conductor_id'] as String?,
      sanitarioId: json['sanitario_id'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tipo_servicio': tipoServicio.name,
      'descripcion': descripcion,
      'fecha_hora': fechaHora.toIso8601String(),
      'direccion': direccion,
      'estado': estado.name,
      'vehiculo_id': vehiculoId,
      'conductor_id': conductorId,
      'sanitario_id': sanitarioId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  Servicio copyWith({
    String? id,
    TipoServicio? tipoServicio,
    String? descripcion,
    DateTime? fechaHora,
    String? direccion,
    ServicioEstado? estado,
    String? vehiculoId,
    String? conductorId,
    String? sanitarioId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Servicio(
      id: id ?? this.id,
      tipoServicio: tipoServicio ?? this.tipoServicio,
      descripcion: descripcion ?? this.descripcion,
      fechaHora: fechaHora ?? this.fechaHora,
      direccion: direccion ?? this.direccion,
      estado: estado ?? this.estado,
      vehiculoId: vehiculoId ?? this.vehiculoId,
      conductorId: conductorId ?? this.conductorId,
      sanitarioId: sanitarioId ?? this.sanitarioId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        tipoServicio,
        descripcion,
        fechaHora,
        direccion,
        estado,
        vehiculoId,
        conductorId,
        sanitarioId,
        createdAt,
        updatedAt,
      ];
}
