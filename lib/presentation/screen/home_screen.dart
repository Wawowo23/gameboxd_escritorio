import 'package:examen_t3_programacion/models/usuario_model.dart';
import 'package:examen_t3_programacion/presentation/widgets/custom_text_form_field.dart';
import 'package:examen_t3_programacion/providers/usuario_provider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});


  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String user = '';
  String pass = '';
  bool encontrado = true;

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UsuarioProvider>(context,listen: false);

    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: Colors.white,

      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image(image: AssetImage('assets/images/fernanbandb.png')),
              SizedBox(height: 30,),
              Form(
                key: _formKey,
                child: Column(
                children: [
                  CustomTextFormField(
                    
                    label: 'Nombre de usuario',
                    icon: Icon(Icons.person),
                    onChanged: (value) {
                      user = value;
                      setState(() {
                        
                      });
                    },
                  ),
                  SizedBox(height: 20,),
                  CustomTextFormField(
                    obscureText: true,
                    label: 'Clave del usuario',
                    icon: Icon(Icons.person),
                    onChanged: (value) {
                      pass = value;
                      setState(() {
                        
                      });
                    },
                  ),
          
                  SizedBox(height: 20,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(onPressed: () {
                        context.pushReplacement('/registro');
                      }, child: Text('Registrarse', style: TextStyle(color: Colors.grey),),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[100]),),
                      SizedBox(width: 30,),
                      ElevatedButton(onPressed: () {
                        
                        userProvider.usuarios.forEach((usuario) {
                          if (usuario.pass == pass && usuario.user == user) {
                            encontrado = true;
                            userProvider.login(usuario);
                            context.pushReplacement('/explora_page');
                          }
                          encontrado = false;
                        });
                      }, 
                      child: Text(
                        'Login',style:  TextStyle(color: Colors.white)),
                        style: ElevatedButton.styleFrom(backgroundColor: colors.primary),)
                    ],
                  )
                ],

              )),
          
              encontrado 
              ? Container()
              : SnackBar(content: Text('Email/Clave incorrecto'))
            
            ],
          ),
        ),
      ),
      
    );
  }
}