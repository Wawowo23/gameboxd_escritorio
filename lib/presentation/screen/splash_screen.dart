import 'package:examen_t3_programacion/models/alojamiento_model.dart';
import 'package:examen_t3_programacion/models/usuario_model.dart';
import 'package:examen_t3_programacion/providers/bnb_provider.dart';
import 'package:examen_t3_programacion/providers/usuario_provider.dart';
import 'package:examen_t3_programacion/services/fernanBNB_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {


  @override
  void initState() {
    super.initState();
    _getDatos();
  }

  

  _getDatos() async {
    FernanbnbService fernanbnbService = FernanbnbService();
    List<Usuario> usuarios = await fernanbnbService.getUsuarios();
    List<Usuario> usuariosFire = await fernanbnbService.getUsuariosPropios();
    List<Alojamiento> alojamientos = await fernanbnbService.getAlojamientos();
    final userProvider = Provider.of<UsuarioProvider>(context,listen: false);
    final alojaProvider = Provider.of<BnbProvider>(context,listen: false);
    userProvider.usuarios.addAll(usuarios);
    userProvider.usuarios.addAll(usuariosFire);
    alojaProvider.alojamientos = alojamientos;
    context.pushReplacement('/home',extra: usuarios);
  }

  @override
  Widget build(BuildContext context) {
    

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          children: [
            Image(
              image: AssetImage('assets/images/fernanbandb.png'),
            ),
            SizedBox(height: 20,),
            CircularProgressIndicator()
          ],
        ),
      ),
    );
  }
}