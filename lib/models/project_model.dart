class ProjectModel {
  String? id;
  String nombreProyecto;
  String categoria;
  String autor;
  String fechaEntrega;
  double calificacion;
  String descripcion;
  String? imagenUrl;

  ProjectModel({
    this.id,
    required this.nombreProyecto,
    required this.categoria,
    required this.autor,
    required this.fechaEntrega,
    required this.calificacion,
    required this.descripcion,
    this.imagenUrl,
  });

  factory ProjectModel.fromJson(Map<dynamic, dynamic> json, String id) {
    return ProjectModel(
      id: id,
      nombreProyecto: json['nombreProyecto'] ?? '',
      categoria: json['categoria'] ?? '',
      autor: json['autor'] ?? '',
      fechaEntrega: json['fechaEntrega'] ?? '',
      calificacion: (json['calificacion'] ?? 0).toDouble(),
      descripcion: json['descripcion'] ?? '',
      imagenUrl: json['imagenUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nombreProyecto': nombreProyecto,
      'categoria': categoria,
      'autor': autor,
      'fechaEntrega': fechaEntrega,
      'calificacion': calificacion,
      'descripcion': descripcion,
      'imagenUrl': imagenUrl,
    };
  }
}
