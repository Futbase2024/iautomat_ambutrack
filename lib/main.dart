import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'blocs/auth/auth_bloc.dart';
import 'repositories/auth_repository.dart';
import 'repositories/usuario_repository.dart';
import 'repositories/vehiculo_repository.dart';
import 'repositories/servicio_repository.dart';
import 'repositories/paciente_repository.dart';
import 'repositories/traslado_repository.dart';
import 'services/supabase_service.dart';
import 'pages/auth/login_page.dart';
import 'pages/home/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializar Supabase
  await Supabase.initialize(
    url: const String.fromEnvironment(
      'SUPABASE_URL',
      defaultValue: 'YOUR_SUPABASE_URL',
    ),
    anonKey: const String.fromEnvironment(
      'SUPABASE_ANON_KEY',
      defaultValue: 'YOUR_SUPABASE_ANON_KEY',
    ),
  );

  runApp(const AmbuTrackApp());
}

class AmbuTrackApp extends StatelessWidget {
  const AmbuTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (_) => SupabaseService(),
        ),
        RepositoryProvider(
          create: (context) => AuthRepository(
            context.read<SupabaseService>(),
          ),
        ),
        RepositoryProvider(
          create: (context) => UsuarioRepository(
            context.read<SupabaseService>(),
          ),
        ),
        RepositoryProvider(
          create: (context) => VehiculoRepository(
            context.read<SupabaseService>(),
          ),
        ),
        RepositoryProvider(
          create: (context) => ServicioRepository(
            context.read<SupabaseService>(),
          ),
        ),
        RepositoryProvider(
          create: (context) => PacienteRepository(
            context.read<SupabaseService>(),
          ),
        ),
        RepositoryProvider(
          create: (context) => TrasladoRepository(
            context.read<SupabaseService>(),
          ),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => AuthBloc(
              authRepository: context.read<AuthRepository>(),
              usuarioRepository: context.read<UsuarioRepository>(),
            )..add(AuthCheckRequested()),
          ),
        ],
        child: MaterialApp(
          title: 'AmbuTrack',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blue,
              brightness: Brightness.light,
            ),
            useMaterial3: true,
            appBarTheme: const AppBarTheme(
              centerTitle: true,
              elevation: 0,
            ),
          ),
          home: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              if (state is AuthLoading) {
                return const Scaffold(
                  body: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }
              if (state is AuthAuthenticated) {
                return const HomePage();
              }
              return const LoginPage();
            },
          ),
        ),
      ),
    );
  }
}
