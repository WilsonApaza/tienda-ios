import 'package:flutter/material.dart';

import '../models/modelos.dart';
import '../state/app_state.dart';

class PaginaPublicar extends StatefulWidget {
  const PaginaPublicar({super.key, required this.alPublicar});

  final VoidCallback alPublicar;

  @override
  State<PaginaPublicar> createState() => _PaginaPublicarState();
}

class _PaginaPublicarState extends State<PaginaPublicar> {
  final _formulario = GlobalKey<FormState>();
  final _titulo = TextEditingController();
  final _precio = TextEditingController();
  final _ciudad = TextEditingController();
  final _descripcion = TextEditingController();
  Categoria _categoria = Categoria.tecnologia;
  bool _enviando = false;

  @override
  void dispose() {
    _titulo.dispose();
    _precio.dispose();
    _ciudad.dispose();
    _descripcion.dispose();
    super.dispose();
  }

  double? _leerPrecio(String? texto) {
    final valor = double.tryParse((texto ?? '').trim().replaceAll(',', '.'));
    return valor != null && valor.isFinite && valor > 0 ? valor : null;
  }

  String? _obligatorio(String? v) =>
      (v ?? '').trim().isEmpty ? 'Campo obligatorio' : null;

  Future<void> _publicar() async {
    if (_enviando || !_formulario.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _enviando = true);
    final estado = AppScope.of(context);
    final mensajes = ScaffoldMessenger.of(context);
    try {
      await estado.publicar(
        Producto(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          titulo: _titulo.text.trim(),
          descripcion: _descripcion.text.trim(),
          precio: _leerPrecio(_precio.text)!,
          categoria: _categoria,
          icono: _categoria.icono,
          vendedor: estado.usuario!.nombre,
          ciudad: _ciudad.text.trim(),
        ),
      );
      _titulo.clear();
      _precio.clear();
      _ciudad.clear();
      _descripcion.clear();
      mensajes.showSnackBar(
        const SnackBar(content: Text('Producto publicado')),
      );
      widget.alPublicar();
    } catch (_) {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No se pudo publicar')),
      );
    } finally {
      if (mounted) setState(() => _enviando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formulario,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            TextFormField(
              controller: _titulo,
              decoration: const InputDecoration(labelText: 'Título'),
              validator: _obligatorio,
            ),
            TextFormField(
              controller: _precio,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(labelText: 'Precio (Bs)'),
              validator: (v) =>
                  _leerPrecio(v) == null ? 'Precio no válido' : null,
            ),
            DropdownButtonFormField<Categoria>(
              value: _categoria,
              decoration: const InputDecoration(labelText: 'Categoría'),
              items: [
                for (final c in Categoria.values)
                  DropdownMenuItem(value: c, child: Text(c.nombre)),
              ],
              onChanged: (c) => _categoria = c!,
            ),
            TextFormField(
              controller: _ciudad,
              decoration: const InputDecoration(labelText: 'Ciudad'),
              validator: _obligatorio,
            ),
            TextFormField(
              controller: _descripcion,
              maxLines: 4,
              decoration: const InputDecoration(labelText: 'Descripción'),
              validator: _obligatorio,
            ),
            FilledButton.icon(
              onPressed: _enviando ? null : _publicar,
              icon: const Icon(Icons.publish),
              label: const Text('Publicar'),
            ),
          ],
        ),
      ),
    );
  }
}
