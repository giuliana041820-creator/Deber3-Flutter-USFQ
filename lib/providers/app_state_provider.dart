import 'package:flutter/material.dart';
import '../models/elementos.dart';

class AppState with ChangeNotifier {
  final List<Elemento> _lista = [
    Elemento(id: '0', titulo: 'Blush', rutaImagen: 'assets/blush.png'),
    Elemento(id: '1', titulo: 'Corrector', rutaImagen: 'assets/corrector.png'),
    Elemento(id: '2', titulo: 'Eucerin', rutaImagen: 'assets/eucerin.png'),
    Elemento(id: '3', titulo: 'Gloss', rutaImagen: 'assets/gloss.png'),
    Elemento(id: '4', titulo: 'Rimel', rutaImagen: 'assets/rimel.png'),
    Elemento(
      id: '5',
      titulo: 'Transparente',
      rutaImagen: 'assets/transparente.png',
    ),
  ];

  List<Elemento> get todos => _lista;
  List<Elemento> get favoritos => _lista.where((e) => e.esFavorito).toList();

  void toggleFavorito(String id) {
    final index = _lista.indexWhere((e) => e.id == id);
    if (index != -1) {
      _lista[index].esFavorito = !_lista[index].esFavorito;
      notifyListeners();
    }
  }
}
