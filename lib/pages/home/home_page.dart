import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/vehiculos/vehiculos_bloc.dart';
import '../../blocs/servicios/servicios_bloc.dart';
import '../../blocs/pacientes/pacientes_bloc.dart';
import '../../blocs/traslados/traslados_bloc.dart';
import '../../models/usuario.dart';
import '../../repositories/vehiculo_repository.dart';
import '../../repositories/servicio_repository.dart';
import '../../repositories/paciente_repository.dart';
import '../../repositories/traslado_repository.dart';
import '../vehiculos/vehiculos_page.dart';
import '../servicios/servicios_page.dart';
import '../pacientes/pacientes_page.dart';
import '../traslados/traslados_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is! AuthAuthenticated) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final usuario = state.usuario;
        final pages = _getPages(usuario);
        final navItems = _getNavItems(usuario);

        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => VehiculosBloc(
                vehiculoRepository: context.read<VehiculoRepository>(),
              )..add(VehiculosLoadRequested()),
            ),
            BlocProvider(
              create: (context) => ServiciosBloc(
                servicioRepository: context.read<ServicioRepository>(),
              )..add(
                  usuario.canViewAllServices
                      ? ServiciosLoadRequested()
                      : ServiciosLoadByUsuarioRequested(usuario.uid),
                ),
            ),
            BlocProvider(
              create: (context) => PacientesBloc(
                pacienteRepository: context.read<PacienteRepository>(),
              )..add(PacientesLoadRequested()),
            ),
            BlocProvider(
              create: (context) => TrasladosBloc(
                trasladoRepository: context.read<TrasladoRepository>(),
              )..add(
                  usuario.canViewAllServices
                      ? TrasladosLoadRequested()
                      : TrasladosLoadByUsuarioRequested(usuario.uid),
                ),
            ),
          ],
          child: Scaffold(
            appBar: AppBar(
              title: const Text('AmbuTrack'),
              actions: [
                IconButton(
                  icon: const Icon(Icons.logout),
                  onPressed: () {
                    context.read<AuthBloc>().add(AuthSignOutRequested());
                  },
                  tooltip: 'Cerrar sesión',
                ),
              ],
            ),
            drawer: _buildDrawer(context, usuario),
            body: IndexedStack(
              index: _currentIndex,
              children: pages,
            ),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _currentIndex,
              onDestinationSelected: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              destinations: navItems,
            ),
          ),
        );
      },
    );
  }

  List<Widget> _getPages(Usuario usuario) {
    final pages = <Widget>[
      const ServiciosPage(),
      const TrasladosPage(),
    ];

    if (usuario.canManageVehicles) {
      pages.add(const VehiculosPage());
    }

    if (usuario.canManageServices) {
      pages.add(const PacientesPage());
    }

    return pages;
  }

  List<NavigationDestination> _getNavItems(Usuario usuario) {
    final items = <NavigationDestination>[
      const NavigationDestination(
        icon: Icon(Icons.medical_services_outlined),
        selectedIcon: Icon(Icons.medical_services),
        label: 'Servicios',
      ),
      const NavigationDestination(
        icon: Icon(Icons.transfer_within_a_station_outlined),
        selectedIcon: Icon(Icons.transfer_within_a_station),
        label: 'Traslados',
      ),
    ];

    if (usuario.canManageVehicles) {
      items.add(
        const NavigationDestination(
          icon: Icon(Icons.local_shipping_outlined),
          selectedIcon: Icon(Icons.local_shipping),
          label: 'Vehículos',
        ),
      );
    }

    if (usuario.canManageServices) {
      items.add(
        const NavigationDestination(
          icon: Icon(Icons.people_outlined),
          selectedIcon: Icon(Icons.people),
          label: 'Pacientes',
        ),
      );
    }

    return items;
  }

  Widget _buildDrawer(BuildContext context, Usuario usuario) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            accountName: Text(usuario.nombreCompleto),
            accountEmail: Text(usuario.email),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Text(
                usuario.nombre[0].toUpperCase(),
                style: TextStyle(
                  fontSize: 32,
                  color: Theme.of(context).primaryColor,
                ),
              ),
            ),
            otherAccountsPictures: [
              Chip(
                label: Text(
                  usuario.rol.displayName,
                  style: const TextStyle(fontSize: 10, color: Colors.white),
                ),
                backgroundColor: Theme.of(context).primaryColor,
                padding: EdgeInsets.zero,
              ),
            ],
          ),
          ListTile(
            leading: const Icon(Icons.medical_services),
            title: const Text('Servicios'),
            selected: _currentIndex == 0,
            onTap: () {
              setState(() => _currentIndex = 0);
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.transfer_within_a_station),
            title: const Text('Traslados'),
            selected: _currentIndex == 1,
            onTap: () {
              setState(() => _currentIndex = 1);
              Navigator.pop(context);
            },
          ),
          if (usuario.canManageVehicles)
            ListTile(
              leading: const Icon(Icons.local_shipping),
              title: const Text('Vehículos'),
              selected: _currentIndex == 2,
              onTap: () {
                setState(() => _currentIndex = 2);
                Navigator.pop(context);
              },
            ),
          if (usuario.canManageServices)
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Pacientes'),
              selected: _currentIndex == (usuario.canManageVehicles ? 3 : 2),
              onTap: () {
                setState(
                    () => _currentIndex = usuario.canManageVehicles ? 3 : 2);
                Navigator.pop(context);
              },
            ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Cerrar sesión'),
            onTap: () {
              Navigator.pop(context);
              context.read<AuthBloc>().add(AuthSignOutRequested());
            },
          ),
        ],
      ),
    );
  }
}
