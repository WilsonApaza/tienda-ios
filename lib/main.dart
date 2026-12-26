import 'package:flutter/material.dart';

import 'data/repositorio.dart';
import 'screens/inicio_sesion.dart';
import 'screens/principal.dart';
import 'state/app_state.dart';
import 'theme.dart';

void main() => runApp(const TiendaApp());

class TiendaApp extends StatefulWidget {
  const TiendaApp({super.key});

  @override
  State<TiendaApp> createState() => _TiendaAppState();
}

class _TiendaAppState extends State<TiendaApp> {
  // Para conectar el backend, cambia RepositorioLocal por tu implementación.
  final _estado = AppState(RepositorioLocal())..cargar();

  @override
  void dispose() {
    _estado.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScope(
      estado: _estado,
      child: MaterialApp(
        title: 'Mi Tienda',
        debugShowCheckedModeBanner: false,
        theme: crearTema(Brightness.light),
        darkTheme: crearTema(Brightness.dark),
        home: const _Raiz(),
      ),
    );
  }
}

class _Raiz extends StatelessWidget {
  const _Raiz();

  @override
  Widget build(BuildContext context) {
    return AppScope.of(context).usuario == null
        ? const PantallaLogin()
        : const PantallaPrincipal();
  }
}
