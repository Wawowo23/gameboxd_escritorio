// import 'package:examen_t3_programacion/models/ruta_model.dart';
// import 'package:examen_t3_programacion/services/fernanBNB_service.dart';
// import 'package:examen_t3_programacion/utils/utils.dart';
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';

// class MainScreen extends StatelessWidget {
//   const MainScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final colors = Theme.of(context).colorScheme;
//     FernanbnbService fernanbnbService = FernanbnbService();
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         title: Text('FernanB&B',style: TextStyle(color: Colors.white),),
//         backgroundColor: colors.primary,
//       ),
//       body: Center(
//         child: FutureBuilder(future: fernanbnbService.getRutas(), builder: (context,AsyncSnapshot<List<Ruta>> snapshot) {
//           return snapshot.hasData 
//           ? ListaRutas(rutas: snapshot.data!)
//           : CircularProgressIndicator();
//         },),
//       ),
//       floatingActionButton: FloatingActionButton(onPressed: () {
//         context.pushReplacement('/');
//       },child: Text('X',style: TextStyle(fontSize: 20, color: colors.primary),),),
//     );
//   }
// }

// class ListaRutas extends StatelessWidget {
//   const ListaRutas({super.key, required this.rutas});

//   final List<Ruta> rutas;

//   @override
//   Widget build(BuildContext context) {
//     final colors = Theme.of(context).colorScheme;

//     return Container(
//       width: MediaQuery.of(context).size.width / 3,
//       child: ListView.builder(
//         itemCount: rutas.length,
//         itemBuilder: (context, index) {
//           return rutas[index].active 
//           ? Column(
//             children: [
//               SizedBox(height: 20,),
//               GestureDetector(
//                 onTap: () {
//                   context.push('/${rutas[index].page}');
//                 },
//                 child: Card(
                  
//                   child: Container(
//                     height: MediaQuery.of(context).size.width / 3,
//                     width: MediaQuery.of(context).size.width / 3,
//                     decoration: BoxDecoration(
//                       color: Colors.grey[300]
//                     ),
              
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(getIconDataUtil(rutas[index].icon), color: colors.primary, size: 40,),
//                         SizedBox(height: 15,),
//                         Text(rutas[index].title, style: TextStyle(fontWeight: FontWeight.bold),),
//                         Text(rutas[index].subtitle ?? '', style: TextStyle(),),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           )
//           : Container();
//         },),
//     );
//   }
// }