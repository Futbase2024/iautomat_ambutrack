import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../models/paciente.dart';
import '../../repositories/paciente_repository.dart';

part 'pacientes_event.dart';
part 'pacientes_state.dart';

class PacientesBloc extends Bloc<PacientesEvent, PacientesState> {
  final PacienteRepository pacienteRepository;

  PacientesBloc({required this.pacienteRepository}) : super(PacientesInitial()) {
    on<PacientesLoadRequested>(_onLoadRequested);
    on<PacienteCreateRequested>(_onCreateRequested);
    on<PacienteUpdateRequested>(_onUpdateRequested);
    on<PacienteDeleteRequested>(_onDeleteRequested);
    on<PacientesSearchRequested>(_onSearchRequested);
  }

  Future<void> _onLoadRequested(
    PacientesLoadRequested event,
    Emitter<PacientesState> emit,
  ) async {
    emit(PacientesLoading());

    try {
      final pacientes = await pacienteRepository.getAll();
      emit(PacientesLoaded(pacientes));
    } catch (e) {
      emit(PacientesError(e.toString()));
    }
  }

  Future<void> _onCreateRequested(
    PacienteCreateRequested event,
    Emitter<PacientesState> emit,
  ) async {
    try {
      await pacienteRepository.create(event.data);
      add(PacientesLoadRequested());
    } catch (e) {
      emit(PacientesError(e.toString()));
    }
  }

  Future<void> _onUpdateRequested(
    PacienteUpdateRequested event,
    Emitter<PacientesState> emit,
  ) async {
    try {
      await pacienteRepository.update(event.id, event.data);
      add(PacientesLoadRequested());
    } catch (e) {
      emit(PacientesError(e.toString()));
    }
  }

  Future<void> _onDeleteRequested(
    PacienteDeleteRequested event,
    Emitter<PacientesState> emit,
  ) async {
    try {
      await pacienteRepository.delete(event.id);
      add(PacientesLoadRequested());
    } catch (e) {
      emit(PacientesError(e.toString()));
    }
  }

  Future<void> _onSearchRequested(
    PacientesSearchRequested event,
    Emitter<PacientesState> emit,
  ) async {
    emit(PacientesLoading());

    try {
      final pacientes = await pacienteRepository.search(event.query);
      emit(PacientesLoaded(pacientes));
    } catch (e) {
      emit(PacientesError(e.toString()));
    }
  }
}
