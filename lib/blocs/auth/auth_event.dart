part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthCheckRequested extends AuthEvent {}

class AuthSignInRequested extends AuthEvent {
  final String email;
  final String password;

  const AuthSignInRequested({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [email, password];
}

class AuthSignUpRequested extends AuthEvent {
  final String email;
  final String password;
  final String nombre;
  final String apellidos;
  final String rol;
  final String? telefono;

  const AuthSignUpRequested({
    required this.email,
    required this.password,
    required this.nombre,
    required this.apellidos,
    required this.rol,
    this.telefono,
  });

  @override
  List<Object?> get props => [email, password, nombre, apellidos, rol, telefono];
}

class AuthSignOutRequested extends AuthEvent {}

class AuthUserChanged extends AuthEvent {
  final Usuario? usuario;

  const AuthUserChanged(this.usuario);

  @override
  List<Object?> get props => [usuario];
}
