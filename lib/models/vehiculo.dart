import 'package:equatable/equatable.dart';

enum VehiculoEstado {
  disponible,
  enServicio,
  mantenimiento,
  fueraDeServicio;

  String get displayName {
    switch (this) {
      case VehiculoEstado.disponible:
        return 'Disponible';
      case VehiculoEstado.enServicio:
        return 'En Servicio';
      case VehiculoEstado.mantenimiento:
        return 'En Mantenimiento';
      case VehiculoEstado.fueraDeServicio:
        return 'Fuera de Servicio';
    }
  }

  static VehiculoEstado fromString(String value) {
    return VehiculoEstado.values.firstWhere(
      (e) => e.name.toLowerCase() == value.toLowerCase().replaceAll('_', ''),
      orElse: () => VehiculoEstado.fueraDeServicio,
    );
  }
}

enum VehiculoTipo {
  ambulancia,
  uvim,
  transporte;

  String get displayName {
    switch (this) {
      case VehiculoTipo.ambulancia:
        return 'Ambulancia';
      case VehiculoTipo.uvim:
        return 'UVIM';
      case VehiculoTipo.transporte:
        return 'Transporte';
    }
  }

  static VehiculoTipo fromString(String value) {
    return VehiculoTipo.values.firstWhere(
      (e) => e.name.toLowerCase() == value.toLowerCase(),
      orElse: () => VehiculoTipo.ambulancia,
    );
  }
}

class Vehiculo extends Equatable {
  final String id;
  final bool activo;
  final int? ano;
  final int camilla;
  final String? conductor;
  final String? equipamiento;
  final VehiculoEstado estado;
  final DateTime? fechaAdquisicion;
  final DateTime? fechaUltimoMantenimiento;
  final DateTime? proximoMantenimiento;
  final String? ubicacion;
  final int kilometraje;
  final String marca;
  final String matricula;
  final String modelo;
  final String? numeroSerie;
  final int sentado;
  final int sillaRuedas;
  final VehiculoTipo tipo;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Vehiculo({
    required this.id,
    required this.activo,
    this.ano,
    required this.camilla,
    this.conductor,
    this.equipamiento,
    required this.estado,
    this.fechaAdquisicion,
    this.fechaUltimoMantenimiento,
    this.proximoMantenimiento,
    this.ubicacion,
    required this.kilometraje,
    required this.marca,
    required this.matricula,
    required this.modelo,
    this.numeroSerie,
    required this.sentado,
    required this.sillaRuedas,
    required this.tipo,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Vehiculo.fromJson(Map<String, dynamic> json) {
    return Vehiculo(
      id: json['id'] as String,
      activo: json['activo'] as bool? ?? true,
      ano: json['ano'] as int?,
      camilla: json['camilla'] as int? ?? 0,
      conductor: json['conductor'] as String?,
      equipamiento: json['equipamiento'] as String?,
      estado: VehiculoEstado.fromString(json['estado'] as String? ?? 'disponible'),
      fechaAdquisicion: json['fecha_adquisicion'] != null
          ? DateTime.parse(json['fecha_adquisicion'] as String)
          : null,
      fechaUltimoMantenimiento: json['fecha_ultimo_mantenimiento'] != null
          ? DateTime.parse(json['fecha_ultimo_mantenimiento'] as String)
          : null,
      proximoMantenimiento: json['proximo_mantenimiento'] != null
          ? DateTime.parse(json['proximo_mantenimiento'] as String)
          : null,
      ubicacion: json['ubicacion'] as String?,
      kilometraje: json['kilometraje'] as int? ?? 0,
      marca: json['marca'] as String,
      matricula: json['matricula'] as String,
      modelo: json['modelo'] as String,
      numeroSerie: json['numero_serie'] as String?,
      sentado: json['sentado'] as int? ?? 0,
      sillaRuedas: json['silla_ruedas'] as int? ?? 0,
      tipo: VehiculoTipo.fromString(json['tipo'] as String? ?? 'ambulancia'),
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'activo': activo,
      'ano': ano,
      'camilla': camilla,
      'conductor': conductor,
      'equipamiento': equipamiento,
      'estado': estado.name,
      'fecha_adquisicion': fechaAdquisicion?.toIso8601String(),
      'fecha_ultimo_mantenimiento': fechaUltimoMantenimiento?.toIso8601String(),
      'proximo_mantenimiento': proximoMantenimiento?.toIso8601String(),
      'ubicacion': ubicacion,
      'kilometraje': kilometraje,
      'marca': marca,
      'matricula': matricula,
      'modelo': modelo,
      'numero_serie': numeroSerie,
      'sentado': sentado,
      'silla_ruedas': sillaRuedas,
      'tipo': tipo.name,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  Vehiculo copyWith({
    String? id,
    bool? activo,
    int? ano,
    int? camilla,
    String? conductor,
    String? equipamiento,
    VehiculoEstado? estado,
    DateTime? fechaAdquisicion,
    DateTime? fechaUltimoMantenimiento,
    DateTime? proximoMantenimiento,
    String? ubicacion,
    int? kilometraje,
    String? marca,
    String? matricula,
    String? modelo,
    String? numeroSerie,
    int? sentado,
    int? sillaRuedas,
    VehiculoTipo? tipo,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Vehiculo(
      id: id ?? this.id,
      activo: activo ?? this.activo,
      ano: ano ?? this.ano,
      camilla: camilla ?? this.camilla,
      conductor: conductor ?? this.conductor,
      equipamiento: equipamiento ?? this.equipamiento,
      estado: estado ?? this.estado,
      fechaAdquisicion: fechaAdquisicion ?? this.fechaAdquisicion,
      fechaUltimoMantenimiento: fechaUltimoMantenimiento ?? this.fechaUltimoMantenimiento,
      proximoMantenimiento: proximoMantenimiento ?? this.proximoMantenimiento,
      ubicacion: ubicacion ?? this.ubicacion,
      kilometraje: kilometraje ?? this.kilometraje,
      marca: marca ?? this.marca,
      matricula: matricula ?? this.matricula,
      modelo: modelo ?? this.modelo,
      numeroSerie: numeroSerie ?? this.numeroSerie,
      sentado: sentado ?? this.sentado,
      sillaRuedas: sillaRuedas ?? this.sillaRuedas,
      tipo: tipo ?? this.tipo,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        activo,
        ano,
        camilla,
        conductor,
        equipamiento,
        estado,
        fechaAdquisicion,
        fechaUltimoMantenimiento,
        proximoMantenimiento,
        ubicacion,
        kilometraje,
        marca,
        matricula,
        modelo,
        numeroSerie,
        sentado,
        sillaRuedas,
        tipo,
        createdAt,
        updatedAt,
      ];
}
