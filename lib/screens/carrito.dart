import 'package:flutter/material.dart';

import '../models/modelos.dart';
import '../state/app_state.dart';
import '../widgets/producto_card.dart';

class PantallaCarrito extends StatefulWidget {
  const PantallaCarrito({super.key});

  @override
  State<PantallaCarrito> createState() => _PantallaCarritoState();
}

class _PantallaCarritoState extends State<PantallaCarrito> {
  bool _enviando = false;

  Future<void> _comprar() async {
    if (_enviando) return;
    setState(() => _enviando = true);
    final estado = AppScope.of(context);
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await estado.comprar();
      mensajes.showSnackBar(
        const SnackBar(content: Text('Pedido de prueba registrado')),
      );
    } catch (_) {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No se pudo registrar el pedido')),
      );
    } finally {
      if (mounted) setState(() => _enviando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final estado = AppScope.of(context);
    final items = estado.carrito.entries.toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Carrito')),
      body: items.isEmpty
          ? const Center(child: Text('Tu carrito está vacío'))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final producto = items[i].key;
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: SizedBox.square(
                            dimension: 64,
                            child:
                                PortadaProducto(producto, tamanoIcono: 30),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(producto.titulo),
                              Text(
                                precioBs(producto.precio),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Quitar uno',
                          onPressed: () =>
                              estado.cambiarCantidad(producto, -1),
                          icon: const Icon(Icons.remove_circle_outline),
                        ),
                        Text('${items[i].value}'),
                        IconButton(
                          tooltip: 'Agregar uno',
                          onPressed: () => estado.cambiarCantidad(producto, 1),
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: items.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: FilledButton(
                  onPressed: _enviando ? null : _comprar,
                  child: Text('Comprar · ${precioBs(estado.totalCarrito)}'),
                ),
              ),
            ),
    );
  }
}
