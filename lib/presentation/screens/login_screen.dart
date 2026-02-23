import 'package:animate_do/animate_do.dart';
import 'package:escritorio_gameboxd/presentation/widgets/custom_text_form_field.dart';
import 'package:escritorio_gameboxd/providers/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String email = '';
  String pass = '';

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);

    void muestraCarga() {

      showDialog(context: context, builder: (context) {
        return AlertDialog(
          
          title: Text('Inicio de sesión',textAlign: TextAlign.center,),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 20,),
              Text('Cargando...')
            ],
          ),
        );
      },);

    }

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Form(
              key: _formKey,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 40),
                    FadeInDown(
                      delay: const Duration(milliseconds: 500),
                      child: const Text(
                        'GAMEBOXD',
                        style: TextStyle(
                          fontSize: 54,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                          letterSpacing: -1.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Bienvenido de nuevo a GameBoxd',
                      style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'La aplicación de reseñas de videojuegos por excelencia',
                      style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontSize: 13,
                          color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 48),
                    CustomTextFormField(
                      tipo: TextInputType.emailAddress,
                      label: 'Email',
                      hint: 'Correo electrónico',
                      icon: const Icon(Icons.email_outlined),
                      validator: (value) {
                        if (value == null || value.isEmpty) return 'Campo requerido';
                        if (value.trim().isEmpty) return 'Campo requerido';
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
                        if (value.trim().isEmpty) return 'Campo requerido';
                        return null;
                      },
                      onChanged: (value) {
                        pass = value;
                        setState(() {});
                      },
                    ),
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: userProvider.cargaPeticion
                            ? null
                            : () async {
                                final isValid = _formKey.currentState!.validate();
                                if (isValid) {
                                  userProvider.cargando();
                                  muestraCarga();
                                  if (await userProvider.login(email, pass)) {
                                    if (context.mounted) context.push('/home');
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
                          'INICIAR SESIÓN',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    GestureDetector(
                      onTap: userProvider.cargaPeticion
                          ? null
                          : () => context.pushReplacement('/home'),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8.0),
                        child: Text(
                          'Entrar sin inicio de sesión',
                          style: TextStyle(
                              color: Colors.grey,
                              decoration: TextDecoration.underline),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text('¿No estás registrado? '),
                        GestureDetector(
                          onTap: userProvider.cargaPeticion
                              ? null
                              : () => context.pushReplacement('/registro'),
                          child: const Text(
                            'Crear Cuenta',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                                fontSize: 16),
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