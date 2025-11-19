import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../models/usuario.dart';
import '../../repositories/auth_repository.dart';
import '../../repositories/usuario_repository.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;
  final UsuarioRepository usuarioRepository;
  StreamSubscription? _authSubscription;

  AuthBloc({
    required this.authRepository,
    required this.usuarioRepository,
  }) : super(AuthInitial()) {
    on<AuthCheckRequested>(_onCheckRequested);
    on<AuthSignInRequested>(_onSignInRequested);
    on<AuthSignUpRequested>(_onSignUpRequested);
    on<AuthSignOutRequested>(_onSignOutRequested);
    on<AuthUserChanged>(_onUserChanged);

    _authSubscription = authRepository.onAuthStateChange.listen((state) async {
      if (state.session != null) {
        final usuario = await usuarioRepository.getById(state.session!.user.id);
        add(AuthUserChanged(usuario));
      } else {
        add(AuthUserChanged(null));
      }
    });
  }

  Future<void> _onCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    try {
      final user = authRepository.currentUser;
      if (user != null) {
        final usuario = await usuarioRepository.getById(user.id);
        if (usuario != null) {
          emit(AuthAuthenticated(usuario));
        } else {
          emit(AuthUnauthenticated());
        }
      } else {
        emit(AuthUnauthenticated());
      }
    } catch (e) {
      emit(AuthUnauthenticated());
    }
  }

  Future<void> _onSignInRequested(
    AuthSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    try {
      final response = await authRepository.signInWithEmail(
        email: event.email,
        password: event.password,
      );

      if (response.user != null) {
        final usuario = await usuarioRepository.getById(response.user!.id);
        if (usuario != null) {
          emit(AuthAuthenticated(usuario));
        } else {
          emit(const AuthFailure('Usuario no encontrado en la base de datos'));
        }
      } else {
        emit(const AuthFailure('Error al iniciar sesión'));
      }
    } catch (e) {
      emit(AuthFailure(_getErrorMessage(e)));
    }
  }

  Future<void> _onSignUpRequested(
    AuthSignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    try {
      final response = await authRepository.signUpWithEmail(
        email: event.email,
        password: event.password,
      );

      if (response.user != null) {
        // Crear el registro del usuario en la tabla usuarios
        final usuario = Usuario(
          uid: response.user!.id,
          nombre: event.nombre,
          apellidos: event.apellidos,
          email: event.email,
          rol: UserRole.fromString(event.rol),
          telefono: event.telefono,
          createdAt: DateTime.now(),
        );

        final createdUsuario = await usuarioRepository.create(usuario);
        emit(AuthAuthenticated(createdUsuario));
      } else {
        emit(const AuthFailure('Error al registrar usuario'));
      }
    } catch (e) {
      emit(AuthFailure(_getErrorMessage(e)));
    }
  }

  Future<void> _onSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());

    try {
      await authRepository.signOut();
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthFailure(_getErrorMessage(e)));
    }
  }

  void _onUserChanged(
    AuthUserChanged event,
    Emitter<AuthState> emit,
  ) {
    if (event.usuario != null) {
      emit(AuthAuthenticated(event.usuario!));
    } else {
      emit(AuthUnauthenticated());
    }
  }

  String _getErrorMessage(dynamic error) {
    final message = error.toString().toLowerCase();

    if (message.contains('invalid login credentials')) {
      return 'Credenciales inválidas';
    } else if (message.contains('email not confirmed')) {
      return 'Email no confirmado';
    } else if (message.contains('user already registered')) {
      return 'El usuario ya está registrado';
    } else if (message.contains('password')) {
      return 'La contraseña debe tener al menos 6 caracteres';
    } else if (message.contains('email')) {
      return 'Email inválido';
    }

    return 'Error: ${error.toString()}';
  }

  @override
  Future<void> close() {
    _authSubscription?.cancel();
    return super.close();
  }
}
