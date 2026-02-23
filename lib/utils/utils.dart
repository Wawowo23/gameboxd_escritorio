import 'package:flutter/material.dart';

IconData getIconDataUtil(String icon) {
  return switch(icon) {
    'lock' => Icons.lock,
    'search' => Icons.search,
    'favorite_border' => Icons.favorite_border,
    'messenger_outline' => Icons.messenger_outline,
    'person_outline' => Icons.person_outline,
    
    String() => throw UnimplementedError(),
  };
  
}