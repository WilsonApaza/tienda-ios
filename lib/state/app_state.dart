import 'package:flutter/material.dart';

import '../data/repositorio.dart';
import '../models/modelos.dart';

class AppState extends ChangeNotifier {
  AppState(this._repo);

  final Repositorio _repo;

  Usuario? usuario;
  List<Producto> productos = [];
  final Set<String> favoritos = {};

  /// Producto -> cantidad.
  final Map<Producto, int> carrito = {};
  final List<Pedido> pedidos = [];
  final List<Producto> misPublicaciones = [];

  int get articulosEnCarrito => carrito.values.fold(0, (a, b) => a + b);
  double get totalCarrito =>
      carrito.entries.fold(0, (s, e) => s + e.key.precio * e.value);

  Future<void> cargar() async {
    productos = List.of(await _repo.obtenerProductos());
    notifyListeners();
  }

  Future<void> iniciarSesion(String correo, String clave) async {
    usuario = await _repo.iniciarSesion(correo, clave);
    notifyListeners();
  }

  Future<void> registrar(String nombre, String correo, String clave) async {
    usuario = await _repo.registrar(nombre, correo, clave);
    notifyListeners();
  }

  void cerrarSesion() {
    usuario = null;
    favoritos.clear();
    carrito.clear();
    pedidos.clear();
    misPublicaciones.clear();
    notifyListeners();
  }

  void alternarFavorito(Producto p) {
    if (!favoritos.remove(p.id)) favoritos.add(p.id);
    notifyListeners();
  }

  void cambiarCantidad(Producto p, int delta) {
    final nueva = (carrito[p] ?? 0) + delta;
    if (nueva <= 0) {
      carrito.remove(p);
    } else {
      carrito[p] = nueva;
    }
    notifyListeners();
  }

  Future<void> comprar() async {
    if (carrito.isEmpty) return;
    final pedido = Pedido(
      numero: 1001 + pedidos.length,
      fecha: DateTime.now(),
      articulos: articulosEnCarrito,
      total: totalCarrito,
    );
    await _repo.crearPedido(pedido);
    pedidos.insert(0, pedido);
    carrito.clear();
    notifyListeners();
  }

  Future<void> publicar(Producto p) async {
    await _repo.publicarProducto(p);
    productos.insert(0, p);
    misPublicaciones.insert(0, p);
    notifyListeners();
  }
}

/// Pone el estado al alcance de toda la app sin paquetes externos.
class AppScope extends InheritedNotifier<AppState> {
  const AppScope({
    super.key,
    required AppState estado,
    required super.child,
  }) : super(notifier: estado);

  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;
}
