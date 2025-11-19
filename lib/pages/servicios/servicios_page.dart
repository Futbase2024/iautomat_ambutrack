import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../blocs/servicios/servicios_bloc.dart';
import '../../models/servicio.dart';

class ServiciosPage extends StatelessWidget {
  const ServiciosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ServiciosBloc, ServiciosState>(
        builder: (context, state) {
          if (state is ServiciosLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ServiciosError) {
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
                      context.read<ServiciosBloc>().add(ServiciosLoadRequested());
                    },
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          if (state is ServiciosLoaded) {
            if (state.servicios.isEmpty) {
              return const Center(
                child: Text('No hay servicios registrados'),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<ServiciosBloc>().add(ServiciosLoadRequested());
              },
              child: ListView.builder(
                itemCount: state.servicios.length,
                itemBuilder: (context, index) {
                  final servicio = state.servicios[index];
                  return _ServicioCard(servicio: servicio);
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showServicioDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showServicioDialog(BuildContext context, [Servicio? servicio]) {
    final isEditing = servicio != null;
    final descripcionController = TextEditingController(text: servicio?.descripcion);
    final direccionController = TextEditingController(text: servicio?.direccion);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(isEditing ? 'Editar Servicio' : 'Nuevo Servicio'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: direccionController,
                decoration: const InputDecoration(
                  labelText: 'Dirección',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: descripcionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Descripción',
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
                'tipo_servicio': 'programado',
                'descripcion': descripcionController.text,
                'direccion': direccionController.text,
                'fecha_hora': DateTime.now().toIso8601String(),
                'estado': 'pendiente',
                'created_at': DateTime.now().toIso8601String(),
                'updated_at': DateTime.now().toIso8601String(),
              };

              if (isEditing) {
                context.read<ServiciosBloc>().add(
                      ServicioUpdateRequested(servicio.id, data),
                    );
              } else {
                context.read<ServiciosBloc>().add(
                      ServicioCreateRequested(data),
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

class _ServicioCard extends StatelessWidget {
  final Servicio servicio;

  const _ServicioCard({required this.servicio});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getEstadoColor(servicio.estado),
          child: const Icon(Icons.medical_services, color: Colors.white),
        ),
        title: Text(servicio.direccion),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(dateFormat.format(servicio.fechaHora)),
            Text(
              servicio.tipoServicio.displayName,
              style: TextStyle(
                color: Theme.of(context).primaryColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        isThreeLine: true,
        trailing: Chip(
          label: Text(
            servicio.estado.displayName,
            style: const TextStyle(fontSize: 10, color: Colors.white),
          ),
          backgroundColor: _getEstadoColor(servicio.estado),
          padding: EdgeInsets.zero,
        ),
      ),
    );
  }

  Color _getEstadoColor(ServicioEstado estado) {
    switch (estado) {
      case ServicioEstado.pendiente:
        return Colors.orange;
      case ServicioEstado.enCurso:
        return Colors.blue;
      case ServicioEstado.completado:
        return Colors.green;
      case ServicioEstado.cancelado:
        return Colors.red;
    }
  }
}
