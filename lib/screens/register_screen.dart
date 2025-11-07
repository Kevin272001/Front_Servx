
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'role_select_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _f = GlobalKey<FormState>();
  final _first = TextEditingController();
  final _last = TextEditingController();
  final _email = TextEditingController();
  final _pwd = TextEditingController();
  bool loading = false;

  Future<void> _submit() async {
    if (!_f.currentState!.validate()) return;
    setState(() => loading = true);
    final payload = {
      'firstName': _first.text.trim(),
      'lastName': _last.text.trim(),
      'email': _email.text.trim(),
      'password': _pwd.text,
    };
    final (code, data) = await ApiService.signup(payload);
    setState(() => loading = false);
    if (code == 201) {
      if (!mounted) return;
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const RoleSelectScreen()));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(data?['error'] ?? 'Error al registrar')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Crear cuenta')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _f,
          child: Column(
            children: [
              TextFormField(
                controller: _first,
                decoration: const InputDecoration(labelText: 'Nombres'),
                validator: (v) => (v==null||v.isEmpty) ? 'Requerido' : null,
              ),
              TextFormField(
                controller: _last,
                decoration: const InputDecoration(labelText: 'Apellidos'),
                validator: (v) => (v==null||v.isEmpty) ? 'Requerido' : null,
              ),
              TextFormField(
                controller: _email,
                decoration: const InputDecoration(labelText: 'Correo'),
                validator: (v) => (v==null||!v.contains('@')) ? 'Correo inválido' : null,
              ),
              TextFormField(
                controller: _pwd,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Contraseña'),
                validator: (v) => (v==null||v.length<6) ? 'Mínimo 6 caracteres' : null,
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: loading ? null : _submit,
                  child: Text(loading ? 'Creando...' : 'Crear cuenta'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
