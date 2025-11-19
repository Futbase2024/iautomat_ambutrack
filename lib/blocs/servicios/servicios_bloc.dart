import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../models/servicio.dart';
import '../../repositories/servicio_repository.dart';

part 'servicios_event.dart';
part 'servicios_state.dart';

class ServiciosBloc extends Bloc<ServiciosEvent, ServiciosState> {
  final ServicioRepository servicioRepository;

  ServiciosBloc({required this.servicioRepository}) : super(ServiciosInitial()) {
    on<ServiciosLoadRequested>(_onLoadRequested);
    on<ServiciosLoadByUsuarioRequested>(_onLoadByUsuarioRequested);
    on<ServicioCreateRequested>(_onCreateRequested);
    on<ServicioUpdateRequested>(_onUpdateRequested);
    on<ServicioDeleteRequested>(_onDeleteRequested);
  }

  Future<void> _onLoadRequested(
    ServiciosLoadRequested event,
    Emitter<ServiciosState> emit,
  ) async {
    emit(ServiciosLoading());

    try {
      final servicios = await servicioRepository.getAll();
      emit(ServiciosLoaded(servicios));
    } catch (e) {
      emit(ServiciosError(e.toString()));
    }
  }

  Future<void> _onLoadByUsuarioRequested(
    ServiciosLoadByUsuarioRequested event,
    Emitter<ServiciosState> emit,
  ) async {
    emit(ServiciosLoading());

    try {
      final servicios = await servicioRepository.getByUsuario(event.usuarioId);
      emit(ServiciosLoaded(servicios));
    } catch (e) {
      emit(ServiciosError(e.toString()));
    }
  }

  Future<void> _onCreateRequested(
    ServicioCreateRequested event,
    Emitter<ServiciosState> emit,
  ) async {
    try {
      await servicioRepository.create(event.data);
      add(ServiciosLoadRequested());
    } catch (e) {
      emit(ServiciosError(e.toString()));
    }
  }

  Future<void> _onUpdateRequested(
    ServicioUpdateRequested event,
    Emitter<ServiciosState> emit,
  ) async {
    try {
      await servicioRepository.update(event.id, event.data);
      add(ServiciosLoadRequested());
    } catch (e) {
      emit(ServiciosError(e.toString()));
    }
  }

  Future<void> _onDeleteRequested(
    ServicioDeleteRequested event,
    Emitter<ServiciosState> emit,
  ) async {
    try {
      await servicioRepository.delete(event.id);
      add(ServiciosLoadRequested());
    } catch (e) {
      emit(ServiciosError(e.toString()));
    }
  }
}
