import 'package:equatable/equatable.dart';

enum UserRole {
  admin,
  coordinador,
  tes,
  tts;

  String get displayName {
    switch (this) {
      case UserRole.admin:
        return 'Administrador';
      case UserRole.coordinador:
        return 'Coordinador';
      case UserRole.tes:
        return 'TES';
      case UserRole.tts:
        return 'TTS';
    }
  }

  static UserRole fromString(String value) {
    return UserRole.values.firstWhere(
      (e) => e.name.toLowerCase() == value.toLowerCase(),
      orElse: () => UserRole.tts,
    );
  }
}

class Usuario extends Equatable {
  final String uid;
  final String nombre;
  final String apellidos;
  final String email;
  final UserRole rol;
  final String? telefono;
  final DateTime createdAt;

  const Usuario({
    required this.uid,
    required this.nombre,
    required this.apellidos,
    required this.email,
    required this.rol,
    this.telefono,
    required this.createdAt,
  });

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      uid: json['uid'] as String,
      nombre: json['nombre'] as String,
      apellidos: json['apellidos'] as String,
      email: json['email'] as String,
      rol: UserRole.fromString(json['rol'] as String),
      telefono: json['telefono'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'nombre': nombre,
      'apellidos': apellidos,
      'email': email,
      'rol': rol.name,
      'telefono': telefono,
      'created_at': createdAt.toIso8601String(),
    };
  }

  Usuario copyWith({
    String? uid,
    String? nombre,
    String? apellidos,
    String? email,
    UserRole? rol,
    String? telefono,
    DateTime? createdAt,
  }) {
    return Usuario(
      uid: uid ?? this.uid,
      nombre: nombre ?? this.nombre,
      apellidos: apellidos ?? this.apellidos,
      email: email ?? this.email,
      rol: rol ?? this.rol,
      telefono: telefono ?? this.telefono,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  String get nombreCompleto => '$nombre $apellidos';

  bool get isAdmin => rol == UserRole.admin;
  bool get isCoordinador => rol == UserRole.coordinador;
  bool get isTES => rol == UserRole.tes;
  bool get isTTS => rol == UserRole.tts;

  bool get canManageUsers => isAdmin;
  bool get canManageVehicles => isAdmin || isCoordinador || isTES;
  bool get canManageServices => isAdmin || isCoordinador;
  bool get canViewAllServices => isAdmin || isCoordinador;

  @override
  List<Object?> get props => [uid, nombre, apellidos, email, rol, telefono, createdAt];
}
