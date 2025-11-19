import 'package:equatable/equatable.dart';

class Paciente extends Equatable {
  final String id;
  final String nombre;
  final String apellidos;
  final String? dni;
  final DateTime? fechaNacimiento;
  final String? telefono;
  final String? direccion;
  final String? observaciones;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Paciente({
    required this.id,
    required this.nombre,
    required this.apellidos,
    this.dni,
    this.fechaNacimiento,
    this.telefono,
    this.direccion,
    this.observaciones,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Paciente.fromJson(Map<String, dynamic> json) {
    return Paciente(
      id: json['id'] as String,
      nombre: json['nombre'] as String,
      apellidos: json['apellidos'] as String,
      dni: json['dni'] as String?,
      fechaNacimiento: json['fecha_nacimiento'] != null
          ? DateTime.parse(json['fecha_nacimiento'] as String)
          : null,
      telefono: json['telefono'] as String?,
      direccion: json['direccion'] as String?,
      observaciones: json['observaciones'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'apellidos': apellidos,
      'dni': dni,
      'fecha_nacimiento': fechaNacimiento?.toIso8601String(),
      'telefono': telefono,
      'direccion': direccion,
      'observaciones': observaciones,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  Paciente copyWith({
    String? id,
    String? nombre,
    String? apellidos,
    String? dni,
    DateTime? fechaNacimiento,
    String? telefono,
    String? direccion,
    String? observaciones,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Paciente(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      apellidos: apellidos ?? this.apellidos,
      dni: dni ?? this.dni,
      fechaNacimiento: fechaNacimiento ?? this.fechaNacimiento,
      telefono: telefono ?? this.telefono,
      direccion: direccion ?? this.direccion,
      observaciones: observaciones ?? this.observaciones,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  String get nombreCompleto => '$nombre $apellidos';

  @override
  List<Object?> get props => [
        id,
        nombre,
        apellidos,
        dni,
        fechaNacimiento,
        telefono,
        direccion,
        observaciones,
        createdAt,
        updatedAt,
      ];
}
