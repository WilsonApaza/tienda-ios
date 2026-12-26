import 'package:flutter/material.dart';

import '../models/modelos.dart';

/// Contrato que el backend deberá cumplir.
abstract class Repositorio {
  Future<Usuario> iniciarSesion(String correo, String clave);
  Future<Usuario> registrar(String nombre, String correo, String clave);
  Future<List<Producto>> obtenerProductos();
  Future<void> publicarProducto(Producto producto);
  Future<void> crearPedido(Pedido pedido);
}

/// Datos de prueba en memoria: se pierden al cerrar la app.
/// ATENCIÓN: acepta cualquier correo y contraseña. No sirve para producción.
class RepositorioLocal implements Repositorio {
  @override
  Future<Usuario> iniciarSesion(String correo, String clave) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    return Usuario(nombre: correo.split('@').first, correo: correo);
  }

  @override
  Future<Usuario> registrar(String nombre, String correo, String clave) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    return Usuario(nombre: nombre, correo: correo);
  }

  @override
  Future<void> publicarProducto(Producto producto) async {}

  @override
  Future<void> crearPedido(Pedido pedido) async {}

  @override
  Future<List<Producto>> obtenerProductos() async => const [
        Producto(
          id: '1',
          titulo: 'Celular 128 GB',
          descripcion: 'Pantalla de 6.5 pulgadas, poco uso, con cargador.',
          precio: 1450,
          categoria: Categoria.tecnologia,
          icono: Icons.smartphone,
          vendedor: 'TecnoCentro',
          ciudad: 'La Paz',
        ),
        Producto(
          id: '2',
          titulo: 'Laptop 14"',
          descripcion: '16 GB de RAM y disco SSD de 512 GB.',
          precio: 4800,
          categoria: Categoria.tecnologia,
          icono: Icons.laptop_mac,
          vendedor: 'Carlos M.',
          ciudad: 'Cochabamba',
        ),
        Producto(
          id: '3',
          titulo: 'Audífonos inalámbricos',
          descripcion: 'Cancelación de ruido y estuche de carga.',
          precio: 280,
          categoria: Categoria.tecnologia,
          icono: Icons.headphones,
          vendedor: 'TecnoCentro',
          ciudad: 'El Alto',
        ),
        Producto(
          id: '4',
          titulo: 'Chamarra de invierno',
          descripcion: 'Impermeable, talla M.',
          precio: 220,
          categoria: Categoria.moda,
          icono: Icons.checkroom,
          vendedor: 'Moda Andina',
          ciudad: 'El Alto',
        ),
        Producto(
          id: '5',
          titulo: 'Reloj clásico',
          descripcion: 'Correa de cuero y resistente al agua.',
          precio: 350,
          categoria: Categoria.moda,
          icono: Icons.watch,
          vendedor: 'Lucía R.',
          ciudad: 'Santa Cruz',
        ),
        Producto(
          id: '6',
          titulo: 'Sofá de 3 plazas',
          descripcion: 'Tela gris, en muy buen estado.',
          precio: 1800,
          categoria: Categoria.hogar,
          icono: Icons.weekend,
          vendedor: 'Muebles Sur',
          ciudad: 'La Paz',
        ),
        Producto(
          id: '7',
          titulo: 'Bicicleta de montaña',
          descripcion: 'Aro 29, 21 velocidades.',
          precio: 1350,
          categoria: Categoria.deportes,
          icono: Icons.pedal_bike,
          vendedor: 'Jorge P.',
          ciudad: 'Cochabamba',
        ),
        Producto(
          id: '8',
          titulo: 'Moto 150 cc',
          descripcion: 'Modelo 2023, documentos al día.',
          precio: 9500,
          categoria: Categoria.vehiculos,
          icono: Icons.two_wheeler,
          vendedor: 'Ana V.',
          ciudad: 'Santa Cruz',
        ),
      ];
}
