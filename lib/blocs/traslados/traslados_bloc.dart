import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../models/traslado.dart';
import '../../repositories/traslado_repository.dart';

part 'traslados_event.dart';
part 'traslados_state.dart';

class TrasladosBloc extends Bloc<TrasladosEvent, TrasladosState> {
  final TrasladoRepository trasladoRepository;

  TrasladosBloc({required this.trasladoRepository}) : super(TrasladosInitial()) {
    on<TrasladosLoadRequested>(_onLoadRequested);
    on<TrasladosLoadByUsuarioRequested>(_onLoadByUsuarioRequested);
    on<TrasladoCreateRequested>(_onCreateRequested);
    on<TrasladoUpdateRequested>(_onUpdateRequested);
    on<TrasladoDeleteRequested>(_onDeleteRequested);
  }

  Future<void> _onLoadRequested(
    TrasladosLoadRequested event,
    Emitter<TrasladosState> emit,
  ) async {
    emit(TrasladosLoading());

    try {
      final traslados = await trasladoRepository.getAll();
      emit(TrasladosLoaded(traslados));
    } catch (e) {
      emit(TrasladosError(e.toString()));
    }
  }

  Future<void> _onLoadByUsuarioRequested(
    TrasladosLoadByUsuarioRequested event,
    Emitter<TrasladosState> emit,
  ) async {
    emit(TrasladosLoading());

    try {
      final traslados = await trasladoRepository.getByUsuario(event.usuarioId);
      emit(TrasladosLoaded(traslados));
    } catch (e) {
      emit(TrasladosError(e.toString()));
    }
  }

  Future<void> _onCreateRequested(
    TrasladoCreateRequested event,
    Emitter<TrasladosState> emit,
  ) async {
    try {
      await trasladoRepository.create(event.data);
      add(TrasladosLoadRequested());
    } catch (e) {
      emit(TrasladosError(e.toString()));
    }
  }

  Future<void> _onUpdateRequested(
    TrasladoUpdateRequested event,
    Emitter<TrasladosState> emit,
  ) async {
    try {
      await trasladoRepository.update(event.id, event.data);
      add(TrasladosLoadRequested());
    } catch (e) {
      emit(TrasladosError(e.toString()));
    }
  }

  Future<void> _onDeleteRequested(
    TrasladoDeleteRequested event,
    Emitter<TrasladosState> emit,
  ) async {
    try {
      await trasladoRepository.delete(event.id);
      add(TrasladosLoadRequested());
    } catch (e) {
      emit(TrasladosError(e.toString()));
    }
  }
}
