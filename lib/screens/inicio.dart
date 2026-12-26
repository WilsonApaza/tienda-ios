import 'package:flutter/material.dart';

import '../models/modelos.dart';
import '../state/app_state.dart';
import '../widgets/carrusel.dart';
import '../widgets/producto_card.dart';

class PaginaInicio extends StatefulWidget {
  const PaginaInicio({super.key});

  @override
  State<PaginaInicio> createState() => _PaginaInicioState();
}

class _PaginaInicioState extends State<PaginaInicio> {
  String _busqueda = '';
  Categoria? _categoria;

  @override
  Widget build(BuildContext context) {
    final filtrados = AppScope.of(context).productos.where((p) {
      return (_categoria == null || p.categoria == _categoria) &&
          p.titulo.toLowerCase().contains(_busqueda.toLowerCase().trim());
    }).toList();

    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (v) => setState(() => _busqueda = v),
              decoration: const InputDecoration(
                hintText: '¿Qué estás buscando?',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
        ),
        const SliverToBoxAdapter(child: Carrusel()),
        SliverToBoxAdapter(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Row(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('Todo'),
                  selected: _categoria == null,
                  onSelected: (_) => setState(() => _categoria = null),
                ),
                for (final c in Categoria.values)
                  ChoiceChip(
                    avatar: Icon(c.icono, size: 18, color: c.color),
                    label: Text(c.nombre),
                    showCheckmark: false,
                    selected: _categoria == c,
                    onSelected: (_) => setState(() => _categoria = c),
                  ),
              ],
            ),
          ),
        ),
        GrillaProductos(filtrados),
      ],
    );
  }
}

class PaginaFavoritos extends StatelessWidget {
  const PaginaFavoritos({super.key});

  @override
  Widget build(BuildContext context) {
    final estado = AppScope.of(context);
    return CustomScrollView(
      slivers: [
        GrillaProductos(
          estado.productos
              .where((p) => estado.favoritos.contains(p.id))
              .toList(),
        ),
      ],
    );
  }
}
