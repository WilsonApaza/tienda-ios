import 'package:flutter/material.dart';

import '../models/modelos.dart';
import '../state/app_state.dart';

class PaginaDashboard extends StatelessWidget {
  const PaginaDashboard({super.key});

  // Ventas de ejemplo; el backend deberá entregar las reales.
  static const _ventas = [
    ('Lun', 320.0),
    ('Mar', 540.0),
    ('Mié', 410.0),
    ('Jue', 780.0),
    ('Vie', 960.0),
    ('Sáb', 1240.0),
    ('Dom', 690.0),
  ];

  @override
  Widget build(BuildContext context) {
    final estado = AppScope.of(context);
    final textos = Theme.of(context).textTheme;
    final colores = Theme.of(context).colorScheme;
    final semana = _ventas.fold(0.0, (s, v) => s + v.$2);
    final maximo = _ventas.map((v) => v.$2).reduce((a, b) => a > b ? a : b);
    final compras = estado.pedidos.fold(0.0, (s, p) => s + p.total);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _Indicador('Ventas de la semana (ejemplo)', precioBs(semana),
            Icons.payments, Colors.green),
        _Indicador('Mis publicaciones', '${estado.misPublicaciones.length}',
            Icons.inventory_2, Colors.indigo),
        _Indicador('Mis compras', precioBs(compras), Icons.shopping_bag,
            Colors.orange),
        _Indicador('Favoritos', '${estado.favoritos.length}', Icons.favorite,
            Colors.pink),
        const SizedBox(height: 12),
        Text('Ventas por día (ejemplo)', style: textos.titleMedium),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                for (final (dia, monto) in _ventas)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 44,
                          child: Text(dia, maxLines: 1, softWrap: false),
                        ),
                        Expanded(
                          child: LinearProgressIndicator(
                            value: monto / maximo,
                            minHeight: 14,
                            borderRadius: BorderRadius.circular(7),
                            backgroundColor: colores.surfaceContainerHighest,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(monto.toStringAsFixed(0)),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text('Mis pedidos', style: textos.titleMedium),
        if (estado.pedidos.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text('Todavía no hiciste pedidos.'),
          ),
        for (final p in estado.pedidos)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.receipt_long),
            title: Text('Pedido #${p.numero}'),
            subtitle: Text(
              '${p.articulos} artículo(s) · '
              '${p.fecha.day}/${p.fecha.month}/${p.fecha.year}',
            ),
            trailing: Text(precioBs(p.total)),
          ),
      ],
    );
  }
}

class _Indicador extends StatelessWidget {
  const _Indicador(this.titulo, this.valor, this.icono, this.color);

  final String titulo;
  final String valor;
  final IconData icono;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: color.withValues(alpha: 0.15),
            child: Icon(icono, color: color),
          ),
          title: Text(titulo),
          subtitle: Text(
            valor,
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
