import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../blocs/pacientes/pacientes_bloc.dart';
import '../../models/paciente.dart';

class PacientesPage extends StatelessWidget {
  const PacientesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<PacientesBloc, PacientesState>(
        builder: (context, state) {
          if (state is PacientesLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is PacientesError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(state.message),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<PacientesBloc>().add(PacientesLoadRequested());
                    },
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          if (state is PacientesLoaded) {
            if (state.pacientes.isEmpty) {
              return const Center(
                child: Text('No hay pacientes registrados'),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<PacientesBloc>().add(PacientesLoadRequested());
              },
              child: ListView.builder(
                itemCount: state.pacientes.length,
                itemBuilder: (context, index) {
                  final paciente = state.pacientes[index];
                  return _PacienteCard(paciente: paciente);
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showPacienteDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showPacienteDialog(BuildContext context, [Paciente? paciente]) {
    final isEditing = paciente != null;
    final nombreController = TextEditingController(text: paciente?.nombre);
    final apellidosController = TextEditingController(text: paciente?.apellidos);
    final dniController = TextEditingController(text: paciente?.dni);
    final telefonoController = TextEditingController(text: paciente?.telefono);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(isEditing ? 'Editar Paciente' : 'Nuevo Paciente'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: apellidosController,
                decoration: const InputDecoration(
                  labelText: 'Apellidos',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: dniController,
                decoration: const InputDecoration(
                  labelText: 'DNI',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: telefonoController,
                decoration: const InputDecoration(
                  labelText: 'Teléfono',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              final data = {
                'nombre': nombreController.text,
                'apellidos': apellidosController.text,
                'dni': dniController.text,
                'telefono': telefonoController.text,
                'created_at': DateTime.now().toIso8601String(),
                'updated_at': DateTime.now().toIso8601String(),
              };

              if (isEditing) {
                context.read<PacientesBloc>().add(
                      PacienteUpdateRequested(paciente.id, data),
                    );
              } else {
                context.read<PacientesBloc>().add(
                      PacienteCreateRequested(data),
                    );
              }

              Navigator.pop(dialogContext);
            },
            child: Text(isEditing ? 'Guardar' : 'Crear'),
          ),
        ],
      ),
    );
  }
}

class _PacienteCard extends StatelessWidget {
  final Paciente paciente;

  const _PacienteCard({required this.paciente});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          child: Text(paciente.nombre[0].toUpperCase()),
        ),
        title: Text(paciente.nombreCompleto),
        subtitle: Text(paciente.dni ?? 'Sin DNI'),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'edit',
              child: Row(
                children: [
                  Icon(Icons.edit),
                  SizedBox(width: 8),
                  Text('Editar'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(Icons.delete, color: Colors.red),
                  SizedBox(width: 8),
                  Text('Eliminar', style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
          ],
          onSelected: (value) {
            if (value == 'delete') {
              context.read<PacientesBloc>().add(
                    PacienteDeleteRequested(paciente.id),
                  );
            }
          },
        ),
      ),
    );
  }
}
