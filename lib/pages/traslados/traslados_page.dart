import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../blocs/traslados/traslados_bloc.dart';
import '../../models/traslado.dart';

class TrasladosPage extends StatelessWidget {
  const TrasladosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<TrasladosBloc, TrasladosState>(
        builder: (context, state) {
          if (state is TrasladosLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is TrasladosError) {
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
                      context.read<TrasladosBloc>().add(TrasladosLoadRequested());
                    },
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          if (state is TrasladosLoaded) {
            if (state.traslados.isEmpty) {
              return const Center(
                child: Text('No hay traslados registrados'),
              );
            }

            return RefreshIndicator(
              onRefresh: () async {
                context.read<TrasladosBloc>().add(TrasladosLoadRequested());
              },
              child: ListView.builder(
                itemCount: state.traslados.length,
                itemBuilder: (context, index) {
                  final traslado = state.traslados[index];
                  return _TrasladoCard(traslado: traslado);
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showTrasladoDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showTrasladoDialog(BuildContext context, [Traslado? traslado]) {
    final isEditing = traslado != null;
    final origenController = TextEditingController(text: traslado?.origen);
    final destinoController = TextEditingController(text: traslado?.destino);
    final observacionesController = TextEditingController(text: traslado?.observaciones);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(isEditing ? 'Editar Traslado' : 'Nuevo Traslado'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: origenController,
                decoration: const InputDecoration(
                  labelText: 'Origen',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: destinoController,
                decoration: const InputDecoration(
                  labelText: 'Destino',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: observacionesController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Observaciones',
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
                'origen': origenController.text,
                'destino': destinoController.text,
                'observaciones': observacionesController.text,
                'fecha_hora': DateTime.now().toIso8601String(),
                'estado': 'programado',
                'created_at': DateTime.now().toIso8601String(),
                'updated_at': DateTime.now().toIso8601String(),
              };

              if (isEditing) {
                context.read<TrasladosBloc>().add(
                      TrasladoUpdateRequested(traslado.id, data),
                    );
              } else {
                context.read<TrasladosBloc>().add(
                      TrasladoCreateRequested(data),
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

class _TrasladoCard extends StatelessWidget {
  final Traslado traslado;

  const _TrasladoCard({required this.traslado});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm');

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: _getEstadoColor(traslado.estado),
                  radius: 16,
                  child: const Icon(
                    Icons.transfer_within_a_station,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        dateFormat.format(traslado.fechaHora),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      Chip(
                        label: Text(
                          traslado.estado.displayName,
                          style: const TextStyle(fontSize: 10, color: Colors.white),
                        ),
                        backgroundColor: _getEstadoColor(traslado.estado),
                        padding: EdgeInsets.zero,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.trip_origin, size: 16, color: Colors.green),
                const SizedBox(width: 8),
                Expanded(child: Text(traslado.origen)),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.location_on, size: 16, color: Colors.red),
                const SizedBox(width: 8),
                Expanded(child: Text(traslado.destino)),
              ],
            ),
            if (traslado.observaciones != null && traslado.observaciones!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                traslado.observaciones!,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontStyle: FontStyle.italic,
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _getEstadoColor(TrasladoEstado estado) {
    switch (estado) {
      case TrasladoEstado.programado:
        return Colors.orange;
      case TrasladoEstado.enCurso:
        return Colors.blue;
      case TrasladoEstado.completado:
        return Colors.green;
      case TrasladoEstado.cancelado:
        return Colors.red;
    }
  }
}
