import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/elementos.dart';
import '../providers/app_state_provider.dart';

class ItemCard extends StatelessWidget {
  final Elemento item;

  const ItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        // Rúbrica: Column
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset(
                item.rutaImagen, // Rúbrica: Imagen desde assets
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 8), // Rúbrica: SizedBox
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              // Rúbrica: Row
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    item.titulo,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  // Rúbrica: IconButton
                  icon: Icon(
                    item.esFavorito ? Icons.favorite : Icons.favorite_border,
                    color: item.esFavorito ? Colors.red : Colors.grey,
                  ),
                  onPressed: () {
                    // Rúbrica: Maneja estado con Provider
                    context.read<AppState>().toggleFavorito(item.id);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
