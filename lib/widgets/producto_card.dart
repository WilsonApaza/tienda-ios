import 'package:flutter/material.dart';

import '../models/modelos.dart';
import '../screens/detalle.dart';
import '../state/app_state.dart';

class PortadaProducto extends StatelessWidget {
  const PortadaProducto(this.producto, {super.key, this.tamanoIcono = 64});

  final Producto producto;
  final double tamanoIcono;

  @override
  Widget build(BuildContext context) {
    final color = producto.categoria.color;
    final dibujo = DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color.withValues(alpha: 0.55), color],
        ),
      ),
      child: Center(
        child: Icon(producto.icono, size: tamanoIcono, color: Colors.white),
      ),
    );
    final url = producto.imagenUrl;
    if (url == null) return dibujo;
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stack) => dibujo,
    );
  }
}

class ProductoCard extends StatelessWidget {
  const ProductoCard(this.producto, {super.key});

  final Producto producto;

  @override
  Widget build(BuildContext context) {
    final estado = AppScope.of(context);
    final esFavorito = estado.favoritos.contains(producto.id);
    final textos = Theme.of(context).textTheme;
    return Card(
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (_) => PantallaDetalle(producto),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  PortadaProducto(producto),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: IconButton.filledTonal(
                      tooltip: 'Favorito',
                      onPressed: () => estado.alternarFavorito(producto),
                      icon: Icon(
                        esFavorito ? Icons.favorite : Icons.favorite_border,
                        color: esFavorito ? Colors.red : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    producto.titulo,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    precioBs(producto.precio),
                    maxLines: 1,
                    style: textos.titleMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    producto.ciudad,
                    maxLines: 1,
                    style: textos.bodySmall,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Cuadrícula de productos para usar dentro de un CustomScrollView.
class GrillaProductos extends StatelessWidget {
  const GrillaProductos(this.productos, {super.key});

  final List<Producto> productos;

  @override
  Widget build(BuildContext context) {
    if (productos.isEmpty) {
      return const SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.all(48),
          child: Text('No hay productos aquí.', textAlign: TextAlign.center),
        ),
      );
    }
    // La parte de texto crece con el tamaño de letra del iPhone.
    final altoTexto = MediaQuery.textScalerOf(context).scale(80);
    return SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: SliverGrid.builder(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 220,
          mainAxisExtent: 140 + altoTexto,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
        ),
        itemCount: productos.length,
        itemBuilder: (context, i) => ProductoCard(productos[i]),
      ),
    );
  }
}
