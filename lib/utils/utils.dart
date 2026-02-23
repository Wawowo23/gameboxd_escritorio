import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Utils {

  static List<Widget> formateaEstrellas(int rating) {
  List<Widget> stars = [];
  
  
  for (int i = 0; i < rating ~/ 2; i++) {
    stars.add(const Icon(Icons.star, size: 12));
  }

  if (rating % 2 != 0) {
    stars.add(const Icon(Icons.star_half, size: 12));
  }
  

  return stars;
}

static String formateoPlaceholder(String titulo) {
    String wrapText(String text, int limit) {
      List<String> words = text.split(' ');
      List<String> lines = [];
      String currentLine = "";

      for (String word in words) {
        if (currentLine.isEmpty) {
          currentLine = word;
        } else if ((currentLine.length + 1 + word.length) > limit) {
          lines.add(currentLine);
          currentLine = word;
        } else {
          currentLine += " $word";
        }
      }
      
      if (currentLine.isNotEmpty) {
        lines.add(currentLine);
      }

      return lines.join(r'\n');
    }

    String textoFinal = wrapText(titulo, 10);

    return textoFinal.replaceAll(' ', '+');
  }

static List<Widget> formateaTags(List<String> tags) {
  return tags.map((tag) => Container(
    margin: const EdgeInsets.only(right: 8, bottom: 8),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: Colors.white10, // Fondo sutil para el tag
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(tag, style: const TextStyle(fontSize: 12)),
  )).toList();
}

  static formateaFecha(dynamic fecha) {
    if (fecha == null) return "N/A";

  DateTime? fechaAProcesar;

  if (fecha is DateTime) {
    fechaAProcesar = fecha;
  } 
  

  if (fechaAProcesar == null) return "N/A";

  
  return DateFormat('d MMM, yyyy').format(fechaAProcesar);
  }

  static String formateaCadena(String cadena) {
    if (cadena.length > 20) return '${cadena.substring(0,20)}...';
    return cadena;
  }

  static String formateaDuracion(int totalMinutos) {
    int horas = totalMinutos ~/ 60;
    int minutos = totalMinutos % 60;
    
    return '$horas h $minutos min';
  }

  static String formateaColor(List<String> generos) {
    if (generos.isEmpty) return "222222"; 

    final generosMinuscula = generos.map((g) => g.toLowerCase()).toList();

    if (generosMinuscula.any((g) => g.contains('terror') || g.contains('horror'))) {
      return "6A1B9A"; // Morado para Terror
    }

    final String generoPrincipal = generosMinuscula.first;

    final Map<String, String> coloresPorGenero = {
      'action': 'E81E25',        // Rojo
      'indie': '00D28A',         // Verde menta
      'adventure': '8B4513',     // Marrón
      'rpg': '1A237E',           // Azul Índigo 
      'strategy': '2196F3',      // Azul
      'shooter': '455A64',       // Gris azulado
      'casual': 'FFC107',        // Ámbar
      'simulation': '4CAF50',    // Verde
      'puzzle': 'E91E63',        // Rosa
      'arcade': '00BCD4',        // Cian
      'platformer': 'FF9800',    // Naranja
      'racing': 'F44336',        // Rojo brillante
      'sports': '1B5E20',        // Verde oscuro
      'fighting': 'BF360C',      // Naranja oscuro
      'family': 'CDDC39',        // Lima
      'board games': '4E342E',   // Marrón madera 
      'educational': '009688',   // Teja/Teal
      'card': '607D8B',          // Gris azulado
      'massively multiplayer': '0D47A1', // Azul oscuro
    };

    return coloresPorGenero[generoPrincipal] ?? "424242";
  }
}
