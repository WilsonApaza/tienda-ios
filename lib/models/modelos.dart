import 'package:flutter/material.dart';

class Usuario {
  const Usuario({required this.nombre, required this.correo});

  final String nombre;
  final String correo;
}

enum Categoria {
  tecnologia('Tecnología', Icons.devices, Color(0xFF6366F1)),
  moda('Moda', Icons.checkroom, Color(0xFFEC4899)),
  hogar('Hogar', Icons.chair, Color(0xFF10B981)),
  deportes('Deportes', Icons.sports_soccer, Color(0xFFF59E0B)),
  vehiculos('Vehículos', Icons.directions_car, Color(0xFF0EA5E9));

  const Categoria(this.nombre, this.icono, this.color);

  final String nombre;
  final IconData icono;
  final Color color;
}

class Producto {
  const Producto({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.precio,
    required this.categoria,
    required this.icono,
    required this.vendedor,
    required this.ciudad,
    this.imagenUrl,
  });

  final String id;
  final String titulo;
  final String descripcion;
  final double precio;
  final Categoria categoria;
  final IconData icono;
  final String vendedor;
  final String ciudad;

  /// Lo llenará el backend. Si es null se dibuja una portada con el icono.
  final String? imagenUrl;
}

class Pedido {
  const Pedido({
    required this.numero,
    required this.fecha,
    required this.articulos,
    required this.total,
  });

  final int numero;
  final DateTime fecha;
  final int articulos;
  final double total;
}

String precioBs(double valor) => 'Bs ${valor.toStringAsFixed(2)}';
