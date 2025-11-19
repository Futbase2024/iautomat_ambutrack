import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../blocs/vehiculos/vehiculos_bloc.dart';
import '../../models/vehiculo.dart';

class VehiculosPage extends StatelessWidget {
  const VehiculosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<VehiculosBloc, VehiculosState>(
        builder: (context, state) {
          if (state is VehiculosLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is VehiculosError) {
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
                      context.read<VehiculosBloc>().add(VehiculosLoadRequested());
                    },
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          if (state is VehiculosLoaded) {
            if (state.vehiculos.isEmpty) {
              return const Center(
                child: Text('No hay vehículos registrados'),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<VehiculosBloc>().add(VehiculosLoadRequested());
              },
              child: ListView.builder(
                itemCount: state.vehiculos.length,
                itemBuilder: (context, index) {
                  final vehiculo = state.vehiculos[index];
                  return _VehiculoCard(vehiculo: vehiculo);
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showVehiculoDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showVehiculoDialog(BuildContext context, [Vehiculo? vehiculo]) {
    final isEditing = vehiculo != null;
    final matriculaController = TextEditingController(text: vehiculo?.matricula);
    final marcaController = TextEditingController(text: vehiculo?.marca);
    final modeloController = TextEditingController(text: vehiculo?.modelo);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(isEditing ? 'Editar Vehículo' : 'Nuevo Vehículo'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: matriculaController,
                decoration: const InputDecoration(
                  labelText: 'Matrícula',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: marcaController,
                decoration: const InputDecoration(
                  labelText: 'Marca',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: modeloController,
                decoration: const InputDecoration(
                  labelText: 'Modelo',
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
                'matricula': matriculaController.text,
                'marca': marcaController.text,
                'modelo': modeloController.text,
                'activo': true,
                'camilla': 1,
                'estado': 'disponible',
                'kilometraje': 0,
                'sentado': 2,
                'silla_ruedas': 0,
                'tipo': 'ambulancia',
                'created_at': DateTime.now().toIso8601String(),
                'updated_at': DateTime.now().toIso8601String(),
              };

              if (isEditing) {
                context.read<VehiculosBloc>().add(
                      VehiculoUpdateRequested(vehiculo.id, data),
                    );
              } else {
                context.read<VehiculosBloc>().add(
                      VehiculoCreateRequested(data),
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

class _VehiculoCard extends StatelessWidget {
  final Vehiculo vehiculo;

  const _VehiculoCard({required this.vehiculo});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getEstadoColor(vehiculo.estado),
          child: const Icon(Icons.local_shipping, color: Colors.white),
        ),
        title: Text(vehiculo.matricula),
        subtitle: Text('${vehiculo.marca} ${vehiculo.modelo}'),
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
              context.read<VehiculosBloc>().add(
                    VehiculoDeleteRequested(vehiculo.id),
                  );
            }
          },
        ),
      ),
    );
  }

  Color _getEstadoColor(VehiculoEstado estado) {
    switch (estado) {
      case VehiculoEstado.disponible:
        return Colors.green;
      case VehiculoEstado.enServicio:
        return Colors.blue;
      case VehiculoEstado.mantenimiento:
        return Colors.orange;
      case VehiculoEstado.fueraDeServicio:
        return Colors.red;
    }
  }
}
