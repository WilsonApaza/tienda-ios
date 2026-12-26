import 'package:flutter/material.dart';

import '../state/app_state.dart';

class PaginaPerfil extends StatelessWidget {
  const PaginaPerfil({super.key});

  @override
  Widget build(BuildContext context) {
    final estado = AppScope.of(context);
    final usuario = estado.usuario;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const CircleAvatar(radius: 48, child: Icon(Icons.person, size: 56)),
        const SizedBox(height: 12),
        Text(
          usuario?.nombre ?? '',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        Text(usuario?.correo ?? '', textAlign: TextAlign.center),
        const SizedBox(height: 32),
        FilledButton.tonalIcon(
          onPressed: estado.cerrarSesion,
          icon: const Icon(Icons.logout),
          label: const Text('Cerrar sesión'),
        ),
      ],
    );
  }
}
