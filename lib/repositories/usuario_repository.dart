import '../models/usuario.dart';
import '../services/supabase_service.dart';

class UsuarioRepository {
  final SupabaseService _supabaseService;
  final String _tableName = 'usuarios';

  UsuarioRepository(this._supabaseService);

  Future<List<Usuario>> getAll() async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .order('created_at', ascending: false);

    return (response as List)
        .map((json) => Usuario.fromJson(json))
        .toList();
  }

  Future<Usuario?> getById(String uid) async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .eq('uid', uid)
        .maybeSingle();

    if (response == null) return null;
    return Usuario.fromJson(response);
  }

  Future<Usuario?> getByEmail(String email) async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .eq('email', email)
        .maybeSingle();

    if (response == null) return null;
    return Usuario.fromJson(response);
  }

  Future<Usuario> create(Usuario usuario) async {
    final response = await _supabaseService
        .from(_tableName)
        .insert(usuario.toJson())
        .select()
        .single();

    return Usuario.fromJson(response);
  }

  Future<Usuario> update(Usuario usuario) async {
    final response = await _supabaseService
        .from(_tableName)
        .update(usuario.toJson())
        .eq('uid', usuario.uid)
        .select()
        .single();

    return Usuario.fromJson(response);
  }

  Future<void> delete(String uid) async {
    await _supabaseService
        .from(_tableName)
        .delete()
        .eq('uid', uid);
  }

  Future<List<Usuario>> getByRol(UserRole rol) async {
    final response = await _supabaseService
        .from(_tableName)
        .select()
        .eq('rol', rol.name)
        .order('nombre');

    return (response as List)
        .map((json) => Usuario.fromJson(json))
        .toList();
  }
}
