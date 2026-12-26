import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme.dart';
import 'carrito.dart';
import 'dashboard.dart';
import 'inicio.dart';
import 'perfil.dart';
import 'publicar.dart';

/// Estructura principal: barra superior, menú lateral y menú inferior.
class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  static const _secciones = [
    ('Inicio', Icons.home_outlined),
    ('Favoritos', Icons.favorite_border),
    ('Vender', Icons.add_circle_outline),
    ('Dashboard', Icons.bar_chart),
    ('Perfil', Icons.person_outline),
  ];

  int _indice = 0;

  void _ir(int i) => setState(() => _indice = i);

  @override
  Widget build(BuildContext context) {
    final estado = AppScope.of(context);
    final paginas = [
      const PaginaInicio(),
      const PaginaFavoritos(),
      PaginaPublicar(alPublicar: () => _ir(0)),
      const PaginaDashboard(),
      const PaginaPerfil(),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(_indice == 0 ? 'Mi Tienda' : _secciones[_indice].$1),
        actions: [
          IconButton(
            tooltip: 'Carrito',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute<void>(builder: (_) => const PantallaCarrito()),
            ),
            icon: Badge(
              isLabelVisible: estado.articulosEnCarrito > 0,
              label: Text('${estado.articulosEnCarrito}'),
              child: const Icon(Icons.shopping_cart_outlined),
            ),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: colorPrimario),
              accountName: Text(estado.usuario?.nombre ?? ''),
              accountEmail: Text(estado.usuario?.correo ?? ''),
              currentAccountPicture: const CircleAvatar(
                child: Icon(Icons.person, size: 36),
              ),
            ),
            for (var i = 0; i < _secciones.length; i++)
              ListTile(
                leading: Icon(_secciones[i].$2),
                title: Text(_secciones[i].$1),
                selected: i == _indice,
                onTap: () {
                  Navigator.pop(context);
                  _ir(i);
                },
              ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Cerrar sesión'),
              onTap: () {
                Navigator.pop(context);
                estado.cerrarSesion();
              },
            ),
          ],
        ),
      ),
      // IndexedStack conserva el scroll y el formulario al cambiar de sección.
      body: IndexedStack(index: _indice, children: paginas),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indice,
        onDestinationSelected: _ir,
        destinations: [
          for (final (nombre, icono) in _secciones)
            NavigationDestination(icon: Icon(icono), label: nombre),
        ],
      ),
    );
  }
}
