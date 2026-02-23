import 'package:escritorio_gameboxd/presentation/widgets/custom_text_form_field.dart';
import 'package:escritorio_gameboxd/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String email = '';
  String usuario = '';
  String pass = '';
  String fecha_nacimiento = '';

  @override
  Widget build(BuildContext context) {
    void muestraCarga() {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Registro', textAlign: TextAlign.center),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 20),
                Text('Cargando...'),
              ],
            ),
          );
        },
      );
    }

    void muestraError() {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Error', textAlign: TextAlign.center),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 20),
                Text('Ha ocurrido un error en el registro'),
              ],
            ),
          );
        },
      );
    }

    final userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Form(
              key: _formKey,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 450),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 30),
                    const Text(
                      'GAMEBOXD',
                      style: TextStyle(
                        fontSize: 54,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                        letterSpacing: -1.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Crea tu cuenta',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
                    ),
                    const Text(
                      'Únete a la mayor comunidad de críticos.',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 32),
                    CustomTextFormField(
                      label: 'Usuario',
                      hint: 'Nombre de usuario',
                      icon: const Icon(Icons.person_outline),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Campo requerido';
                        return null;
                      },
                      onChanged: (value) {
                        usuario = value;
                        setState(() {});
                      },
                    ),
                    const SizedBox(height: 16),
                    CustomTextFormField(
                      tipo: TextInputType.emailAddress,
                      label: 'Email',
                      hint: 'Correo electrónico',
                      icon: const Icon(Icons.email_outlined),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Campo requerido';
                        return null;
                      },
                      onChanged: (value) {
                        email = value;
                        setState(() {});
                      },
                    ),
                    const SizedBox(height: 16),
                    CustomTextFormField(
                      label: 'Contraseña',
                      hint: 'Contraseña',
                      obscureText: true,
                      icon: const Icon(Icons.lock_outline),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Campo requerido';
                        final passwordRegExp = RegExp(r'^(?=.*[A-Za-z])(?=.*\d)');
                        if (!passwordRegExp.hasMatch(value)) {
                          return 'Debe incluir letras y números';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        pass = value;
                        setState(() {});
                      },
                    ),
                    const SizedBox(height: 16),
                    CustomTextFormField(
                      label: 'Fecha Nacimiento',
                      hint: 'DD/MM/AAAA',
                      icon: const Icon(Icons.calendar_today_outlined),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Campo requerido';
                        return null;
                      },
                      onChanged: (value) {
                        fecha_nacimiento = value;
                        setState(() {});
                      },
                    ),
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () async {
                          final isValid = _formKey.currentState!.validate();
                          if (isValid) {
                            userProvider.cargando();
                            muestraCarga();
                            if (await userProvider.registro(
                              email,
                              pass,
                              usuario,
                              fecha_nacimiento,
                            )) {
                              if (context.mounted) context.pushReplacement('/home');
                            } else {
                              context.pop();
                              muestraError();
                            }
                            userProvider.cargando();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'REGISTRAR',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('¿Ya tienes una cuenta? '),
                        GestureDetector(
                          onTap: userProvider.cargaPeticion
                              ? null
                              : () => context.pushReplacement('/'),
                          child: const Text(
                            'Iniciar sesión',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
