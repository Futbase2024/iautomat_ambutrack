import '../models/servicio.dart';
import '../services/supabase_service.dart';

class ServicioRepository {
  final SupabaseService _supabaseService;
  final String _tableName = 'servicios';

  ServicioRepository(this._supabaseService);

  Future<List<Servicio>> getAll() async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .order('fecha_hora', ascending: false);

    return (response as List)
        .map((json) => Servicio.fromJson(json))
        .toList();
  }

  Future<Servicio?> getById(String id) async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .eq('id', id)
        .maybeSingle();

    if (response == null) return null;
    return Servicio.fromJson(response);
  }

  Future<Servicio> create(Map<String, dynamic> data) async {
    final response = await _supabaseService
        .from(_tableName)
        .insert(data)
        .select()
        .single();

    return Servicio.fromJson(response);
  }

  Future<Servicio> update(String id, Map<String, dynamic> data) async {
    data['updated_at'] = DateTime.now().toIso8601String();

    final response = await _supabaseService
        .from(_tableName)
        .update(data)
        .eq('id', id)
        .select()
        .single();

    return Servicio.fromJson(response);
  }

  Future<void> delete(String id) async {
    await _supabaseService
        .from(_tableName)
        .delete()
        .eq('id', id);
  }

  Future<List<Servicio>> getByEstado(ServicioEstado estado) async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .eq('estado', estado.name)
        .order('fecha_hora', ascending: false);

    return (response as List)
        .map((json) => Servicio.fromJson(json))
        .toList();
  }

  Future<List<Servicio>> getByUsuario(String usuarioId) async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .or('conductor_id.eq.$usuarioId,sanitario_id.eq.$usuarioId')
        .order('fecha_hora', ascending: false);

    return (response as List)
        .map((json) => Servicio.fromJson(json))
        .toList();
  }

  Future<List<Servicio>> getPendientes() async {
    return getByEstado(ServicioEstado.pendiente);
  }

  Future<List<Servicio>> getEnCurso() async {
    return getByEstado(ServicioEstado.enCurso);
  }

  Future<List<Servicio>> getByDateRange(DateTime start, DateTime end) async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .gte('fecha_hora', start.toIso8601String())
        .lte('fecha_hora', end.toIso8601String())
        .order('fecha_hora');

    return (response as List)
        .map((json) => Servicio.fromJson(json))
        .toList();
  }
}
