import '../models/vehiculo.dart';
import '../services/supabase_service.dart';

class VehiculoRepository {
  final SupabaseService _supabaseService;
  final String _tableName = 'vehiculos';

  VehiculoRepository(this._supabaseService);

  Future<List<Vehiculo>> getAll() async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .order('matricula');

    return (response as List)
        .map((json) => Vehiculo.fromJson(json))
        .toList();
  }

  Future<Vehiculo?> getById(String id) async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .eq('id', id)
        .maybeSingle();

    if (response == null) return null;
    return Vehiculo.fromJson(response);
  }

  Future<Vehiculo> create(Map<String, dynamic> data) async {
    final response = await _supabaseService
        .from(_tableName)
        .insert(data)
        .select()
        .single();

    return Vehiculo.fromJson(response);
  }

  Future<Vehiculo> update(String id, Map<String, dynamic> data) async {
    data['updated_at'] = DateTime.now().toIso8601String();

    final response = await _supabaseService
        .from(_tableName)
        .update(data)
        .eq('id', id)
        .select()
        .single();

    return Vehiculo.fromJson(response);
  }

  Future<void> delete(String id) async {
    await _supabaseService
        .from(_tableName)
        .delete()
        .eq('id', id);
  }

  Future<List<Vehiculo>> getByEstado(VehiculoEstado estado) async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .eq('estado', estado.name)
        .order('matricula');

    return (response as List)
        .map((json) => Vehiculo.fromJson(json))
        .toList();
  }

  Future<List<Vehiculo>> getDisponibles() async {
    return getByEstado(VehiculoEstado.disponible);
  }

  Future<List<Vehiculo>> getActivos() async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .eq('activo', true)
        .order('matricula');

    return (response as List)
        .map((json) => Vehiculo.fromJson(json))
        .toList();
  }
}
