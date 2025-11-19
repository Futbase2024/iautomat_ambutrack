import '../models/traslado.dart';
import '../services/supabase_service.dart';

class TrasladoRepository {
  final SupabaseService _supabaseService;
  final String _tableName = 'traslados';

  TrasladoRepository(this._supabaseService);

  Future<List<Traslado>> getAll() async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .order('fecha_hora', ascending: false);

    return (response as List)
        .map((json) => Traslado.fromJson(json))
        .toList();
  }

  Future<Traslado?> getById(String id) async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .eq('id', id)
        .maybeSingle();

    if (response == null) return null;
    return Traslado.fromJson(response);
  }

  Future<Traslado> create(Map<String, dynamic> data) async {
    final response = await _supabaseService
        .from(_tableName)
        .insert(data)
        .select()
        .single();

    return Traslado.fromJson(response);
  }

  Future<Traslado> update(String id, Map<String, dynamic> data) async {
    data['updated_at'] = DateTime.now().toIso8601String();

    final response = await _supabaseService
        .from(_tableName)
        .update(data)
        .eq('id', id)
        .select()
        .single();

    return Traslado.fromJson(response);
  }

  Future<void> delete(String id) async {
    await _supabaseService
        .from(_tableName)
        .delete()
        .eq('id', id);
  }

  Future<List<Traslado>> getByEstado(TrasladoEstado estado) async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .eq('estado', estado.name)
        .order('fecha_hora', ascending: false);

    return (response as List)
        .map((json) => Traslado.fromJson(json))
        .toList();
  }

  Future<List<Traslado>> getByUsuario(String usuarioId) async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .or('conductor_id.eq.$usuarioId,sanitario_id.eq.$usuarioId')
        .order('fecha_hora', ascending: false);

    return (response as List)
        .map((json) => Traslado.fromJson(json))
        .toList();
  }

  Future<List<Traslado>> getByPaciente(String pacienteId) async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .eq('paciente_id', pacienteId)
        .order('fecha_hora', ascending: false);

    return (response as List)
        .map((json) => Traslado.fromJson(json))
        .toList();
  }

  Future<List<Traslado>> getProgramados() async {
    return getByEstado(TrasladoEstado.programado);
  }

  Future<List<Traslado>> getEnCurso() async {
    return getByEstado(TrasladoEstado.enCurso);
  }

  Future<List<Traslado>> getByDateRange(DateTime start, DateTime end) async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .gte('fecha_hora', start.toIso8601String())
        .lte('fecha_hora', end.toIso8601String())
        .order('fecha_hora');

    return (response as List)
        .map((json) => Traslado.fromJson(json))
        .toList();
  }
}
