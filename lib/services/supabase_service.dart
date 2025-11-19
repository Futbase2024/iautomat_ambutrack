import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  final SupabaseClient client = Supabase.instance.client;

  // Auth
  GoTrueClient get auth => client.auth;

  // Current user
  User? get currentUser => client.auth.currentUser;

  // Session
  Session? get currentSession => client.auth.currentSession;

  // Realtime
  RealtimeClient get realtime => client.realtime;

  // Database queries
  SupabaseQueryBuilder from(String table) => client.from(table);

  // Auth state changes stream
  Stream<AuthState> get onAuthStateChange => client.auth.onAuthStateChange;
}
