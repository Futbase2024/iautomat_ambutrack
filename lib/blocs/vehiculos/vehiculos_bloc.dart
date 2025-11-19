import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../models/vehiculo.dart';
import '../../repositories/vehiculo_repository.dart';

part 'vehiculos_event.dart';
part 'vehiculos_state.dart';

class VehiculosBloc extends Bloc<VehiculosEvent, VehiculosState> {
  final VehiculoRepository vehiculoRepository;

  VehiculosBloc({required this.vehiculoRepository}) : super(VehiculosInitial()) {
    on<VehiculosLoadRequested>(_onLoadRequested);
    on<VehiculoCreateRequested>(_onCreateRequested);
    on<VehiculoUpdateRequested>(_onUpdateRequested);
    on<VehiculoDeleteRequested>(_onDeleteRequested);
  }

  Future<void> _onLoadRequested(
    VehiculosLoadRequested event,
    Emitter<VehiculosState> emit,
  ) async {
    emit(VehiculosLoading());

    try {
      final vehiculos = await vehiculoRepository.getAll();
      emit(VehiculosLoaded(vehiculos));
    } catch (e) {
      emit(VehiculosError(e.toString()));
    }
  }

  Future<void> _onCreateRequested(
    VehiculoCreateRequested event,
    Emitter<VehiculosState> emit,
  ) async {
    try {
      await vehiculoRepository.create(event.data);
      add(VehiculosLoadRequested());
    } catch (e) {
      emit(VehiculosError(e.toString()));
    }
  }

  Future<void> _onUpdateRequested(
    VehiculoUpdateRequested event,
    Emitter<VehiculosState> emit,
  ) async {
    try {
      await vehiculoRepository.update(event.id, event.data);
      add(VehiculosLoadRequested());
    } catch (e) {
      emit(VehiculosError(e.toString()));
    }
  }

  Future<void> _onDeleteRequested(
    VehiculoDeleteRequested event,
    Emitter<VehiculosState> emit,
  ) async {
    try {
      await vehiculoRepository.delete(event.id);
      add(VehiculosLoadRequested());
    } catch (e) {
      emit(VehiculosError(e.toString()));
    }
  }
}
