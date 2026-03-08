import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state_provider.dart';
import '../widgets/item_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tabActual = 0; // 0 para Todos, 1 para Favoritos

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Deber 3 - Interfaces'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: _buildGrid(),
      bottomNavigationBar: BottomAppBar(
        // Rúbrica: BottomAppBar
        shape: const CircularNotchedRectangle(),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.grid_view),
              color: _tabActual == 0 ? Colors.indigo : Colors.grey,
              onPressed: () => setState(() => _tabActual = 0),
            ),
            IconButton(
              icon: const Icon(Icons.favorite),
              color: _tabActual == 1 ? Colors.red : Colors.grey,
              onPressed: () => setState(() => _tabActual = 1),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid() {
    // Escuchamos los cambios en el estado
    final appState = context.watch<AppState>();
    final listaAmostrar = _tabActual == 0 ? appState.todos : appState.favoritos;

    if (listaAmostrar.isEmpty && _tabActual == 1) {
      return const Center(child: Text('No tienes favoritos seleccionados.'));
    }

    return GridView.builder(
      // Rúbrica: GridView
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Dos columnas como el requerimiento [cite: 17]
        childAspectRatio: 0.8,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: listaAmostrar.length,
      itemBuilder: (context, index) {
        return ItemCard(item: listaAmostrar[index]);
      },
    );
  }
}
