import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme.dart';

class PantallaLogin extends StatefulWidget {
  const PantallaLogin({super.key});

  @override
  State<PantallaLogin> createState() => _PantallaLoginState();
}

class _PantallaLoginState extends State<PantallaLogin> {
  final _formulario = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _correo = TextEditingController();
  final _clave = TextEditingController();
  bool _registro = false;
  bool _ocultar = true;
  bool _cargando = false;

  @override
  void dispose() {
    _nombre.dispose();
    _correo.dispose();
    _clave.dispose();
    super.dispose();
  }

  Future<void> _enviar() async {
    if (_cargando || !_formulario.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _cargando = true);
    final estado = AppScope.of(context);
    final mensajes = ScaffoldMessenger.of(context);
    try {
      final correo = _correo.text.trim();
      if (_registro) {
        await estado.registrar(_nombre.text.trim(), correo, _clave.text);
      } else {
        await estado.iniciarSesion(correo, _clave.text);
      }
    } catch (_) {
      mensajes.showSnackBar(
        const SnackBar(content: Text('No se pudo ingresar. Intenta de nuevo.')),
      );
    } finally {
      if (mounted) setState(() => _cargando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [colorPrimario, Color(0xFF7C3AED)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(
                  children: [
                    const Icon(Icons.storefront, size: 72, color: Colors.white),
                    const Text(
                      'Mi Tienda',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Card(
                      color: Theme.of(context).colorScheme.surface,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: _formularioCampos(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _formularioCampos() {
    return Form(
      key: _formulario,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            _registro ? 'Crear cuenta' : 'Iniciar sesión',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          if (_registro) ...[
            TextFormField(
              key: const Key('nombre'),
              controller: _nombre,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Nombre',
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: (v) =>
                  (v ?? '').trim().isEmpty ? 'Escribe tu nombre' : null,
            ),
            const SizedBox(height: 12),
          ],
          TextFormField(
            key: const Key('correo'),
            controller: _correo,
            keyboardType: TextInputType.emailAddress,
            autocorrect: false,
            textInputAction: TextInputAction.next,
            decoration: const InputDecoration(
              labelText: 'Correo',
              prefixIcon: Icon(Icons.mail_outline),
            ),
            validator: (v) =>
                RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch((v ?? '').trim())
                    ? null
                    : 'Correo no válido',
          ),
          const SizedBox(height: 12),
          TextFormField(
            key: const Key('clave'),
            controller: _clave,
            obscureText: _ocultar,
            onFieldSubmitted: (_) => _enviar(),
            decoration: InputDecoration(
              labelText: 'Contraseña',
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                tooltip: _ocultar ? 'Mostrar' : 'Ocultar',
                onPressed: () => setState(() => _ocultar = !_ocultar),
                icon: Icon(
                  _ocultar ? Icons.visibility : Icons.visibility_off,
                ),
              ),
            ),
            validator: (v) =>
                (v ?? '').length < 6 ? 'Mínimo 6 caracteres' : null,
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _cargando ? null : _enviar,
            child: _cargando
                ? const SizedBox.square(
                    dimension: 22,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(_registro ? 'Registrarme' : 'Entrar'),
          ),
          TextButton(
            onPressed: _cargando
                ? null
                : () => setState(() => _registro = !_registro),
            child: Text(
              _registro ? 'Ya tengo cuenta' : 'No tengo cuenta, registrarme',
            ),
          ),
        ],
      ),
    );
  }
}
