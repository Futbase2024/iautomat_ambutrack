import '../models/paciente.dart';
import '../services/supabase_service.dart';

class PacienteRepository {
  final SupabaseService _supabaseService;
  final String _tableName = 'pacientes';

  PacienteRepository(this._supabaseService);

  Future<List<Paciente>> getAll() async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .order('apellidos');

    return (response as List)
        .map((json) => Paciente.fromJson(json))
        .toList();
  }

  Future<Paciente?> getById(String id) async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .eq('id', id)
        .maybeSingle();

    if (response == null) return null;
    return Paciente.fromJson(response);
  }

  Future<Paciente?> getByDni(String dni) async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .eq('dni', dni)
        .maybeSingle();

    if (response == null) return null;
    return Paciente.fromJson(response);
  }

  Future<Paciente> create(Map<String, dynamic> data) async {
    final response = await _supabaseService
        .from(_tableName)
        .insert(data)
        .select()
        .single();

    return Paciente.fromJson(response);
  }

  Future<Paciente> update(String id, Map<String, dynamic> data) async {
    data['updated_at'] = DateTime.now().toIso8601String();

    final response = await _supabaseService
        .from(_tableName)
        .update(data)
        .eq('id', id)
        .select()
        .single();

    return Paciente.fromJson(response);
  }

  Future<void> delete(String id) async {
    await _supabaseService
        .from(_tableName)
        .delete()
        .eq('id', id);
  }

  Future<List<Paciente>> search(String query) async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .or('nombre.ilike.%$query%,apellidos.ilike.%$query%,dni.ilike.%$query%')
        .order('apellidos');

    return (response as List)
        .map((json) => Paciente.fromJson(json))
        .toList();
  }
}
