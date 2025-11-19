import 'package:equatable/equatable.dart';

enum TrasladoEstado {
  programado,
  enCurso,
  completado,
  cancelado;

  String get displayName {
    switch (this) {
      case TrasladoEstado.programado:
        return 'Programado';
      case TrasladoEstado.enCurso:
        return 'En Curso';
      case TrasladoEstado.completado:
        return 'Completado';
      case TrasladoEstado.cancelado:
        return 'Cancelado';
    }
  }

  static TrasladoEstado fromString(String value) {
    return TrasladoEstado.values.firstWhere(
      (e) => e.name.toLowerCase() == value.toLowerCase().replaceAll('_', ''),
      orElse: () => TrasladoEstado.programado,
    );
  }
}

class Traslado extends Equatable {
  final String id;
  final String? pacienteId;
  final String? vehiculoId;
  final String? conductorId;
  final String? sanitarioId;
  final String origen;
  final String destino;
  final DateTime fechaHora;
  final TrasladoEstado estado;
  final String? observaciones;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Traslado({
    required this.id,
    this.pacienteId,
    this.vehiculoId,
    this.conductorId,
    this.sanitarioId,
    required this.origen,
    required this.destino,
    required this.fechaHora,
    required this.estado,
    this.observaciones,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Traslado.fromJson(Map<String, dynamic> json) {
    return Traslado(
      id: json['id'] as String,
      pacienteId: json['paciente_id'] as String?,
      vehiculoId: json['vehiculo_id'] as String?,
      conductorId: json['conductor_id'] as String?,
      sanitarioId: json['sanitario_id'] as String?,
      origen: json['origen'] as String,
      destino: json['destino'] as String,
      fechaHora: DateTime.parse(json['fecha_hora'] as String),
      estado: TrasladoEstado.fromString(json['estado'] as String),
      observaciones: json['observaciones'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'paciente_id': pacienteId,
      'vehiculo_id': vehiculoId,
      'conductor_id': conductorId,
      'sanitario_id': sanitarioId,
      'origen': origen,
      'destino': destino,
      'fecha_hora': fechaHora.toIso8601String(),
      'estado': estado.name,
      'observaciones': observaciones,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  Traslado copyWith({
    String? id,
    String? pacienteId,
    String? vehiculoId,
    String? conductorId,
    String? sanitarioId,
    String? origen,
    String? destino,
    DateTime? fechaHora,
    TrasladoEstado? estado,
    String? observaciones,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Traslado(
      id: id ?? this.id,
      pacienteId: pacienteId ?? this.pacienteId,
      vehiculoId: vehiculoId ?? this.vehiculoId,
      conductorId: conductorId ?? this.conductorId,
      sanitarioId: sanitarioId ?? this.sanitarioId,
      origen: origen ?? this.origen,
      destino: destino ?? this.destino,
      fechaHora: fechaHora ?? this.fechaHora,
      estado: estado ?? this.estado,
      observaciones: observaciones ?? this.observaciones,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        pacienteId,
        vehiculoId,
        conductorId,
        sanitarioId,
        origen,
        destino,
        fechaHora,
        estado,
        observaciones,
        createdAt,
        updatedAt,
      ];
}
