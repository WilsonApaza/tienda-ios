import 'dart:async';

import 'package:flutter/material.dart';

import '../theme.dart';

/// Carrusel de banners con avance automático.
class Carrusel extends StatefulWidget {
  const Carrusel({super.key});

  @override
  State<Carrusel> createState() => _CarruselState();
}

class _CarruselState extends State<Carrusel> {
  static const _banners = [
    ('Ofertas de fin de año', 'Aprovecha precios rebajados',
        Icons.local_offer, colorAcento),
    ('Vende lo que ya no usas', 'Publica en menos de un minuto',
        Icons.sell, colorPrimario),
    ('Tecnología', 'Celulares, laptops y más',
        Icons.devices, Color(0xFF0D9488)),
  ];

  final _controlador = PageController(viewportFraction: 0.9);
  late final Timer _reloj;
  int _actual = 0;

  @override
  void initState() {
    super.initState();
    _reloj = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!_controlador.hasClients) return;
      _controlador.animateToPage(
        (_actual + 1) % _banners.length,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _reloj.cancel();
    _controlador.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 160,
          child: PageView.builder(
            controller: _controlador,
            itemCount: _banners.length,
            onPageChanged: (i) => setState(() => _actual = i),
            itemBuilder: (context, i) {
              final (titulo, texto, icono, color) = _banners[i];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 6),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  gradient: LinearGradient(
                    colors: [color, color.withValues(alpha: 0.65)],
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              titulo,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              texto,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Icon(icono, size: 72, color: Colors.white70),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < _banners.length; i++)
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: i == _actual ? 20 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: i == _actual
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
