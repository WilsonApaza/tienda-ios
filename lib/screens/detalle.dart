import 'package:flutter/material.dart';

import '../models/modelos.dart';
import '../state/app_state.dart';
import '../widgets/producto_card.dart';
import 'carrito.dart';

class PantallaDetalle extends StatelessWidget {
  const PantallaDetalle(this.producto, {super.key});

  final Producto producto;

  @override
  Widget build(BuildContext context) {
    final estado = AppScope.of(context);
    final textos = Theme.of(context).textTheme;
    final esFavorito = estado.favoritos.contains(producto.id);
    return Scaffold(
      appBar: AppBar(
        title: Text(producto.categoria.nombre),
        actions: [
          IconButton(
            tooltip: 'Favorito',
            onPressed: () => estado.alternarFavorito(producto),
            icon: Icon(esFavorito ? Icons.favorite : Icons.favorite_border),
          ),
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
      body: ListView(
        children: [
          SizedBox(
            height: 280,
            child: PortadaProducto(producto, tamanoIcono: 140),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(producto.titulo, style: textos.headlineSmall),
                Text(
                  precioBs(producto.precio),
                  style: textos.headlineMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Text(producto.descripcion, style: textos.bodyLarge),
                const Divider(height: 32),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const CircleAvatar(child: Icon(Icons.store)),
                  title: Text(producto.vendedor),
                  subtitle: Text(producto.ciudad),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            onPressed: () {
              estado.cambiarCantidad(producto, 1);
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(content: Text('Agregado al carrito')),
                );
            },
            icon: const Icon(Icons.add_shopping_cart),
            label: const Text('Agregar al carrito'),
          ),
        ),
      ),
    );
  }
}
