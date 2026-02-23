import 'package:examen_t3_programacion/presentation/widgets/custom_text_form_field.dart';
import 'package:examen_t3_programacion/providers/usuario_provider.dart';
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

  String user = '';
  String pass = '';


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
                        
                        userProvider.registro(user,pass);
                        
                      }, 
                      child: Text(
                        'Registro',style:  TextStyle(color: Colors.white)),
                        style: ElevatedButton.styleFrom(backgroundColor: colors.primary),)
                    ],
                  )
                ],

              )),
          
              
            
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: () {
        context.pushReplacement('/home');
      }),
    );
  }
}