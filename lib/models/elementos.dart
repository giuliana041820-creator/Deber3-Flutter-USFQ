class Elemento {
  final String id;
  final String titulo;
  final String rutaImagen;
  bool esFavorito;

  Elemento({
    required this.id,
    required this.titulo,
    required this.rutaImagen,
    this.esFavorito = false,
  });
}
