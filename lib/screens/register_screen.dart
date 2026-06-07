import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/project_model.dart';
import '../providers/project_provider.dart';

class RegisterScreen extends StatefulWidget {
  final ProjectModel? projectToEdit;

  const RegisterScreen({super.key, this.projectToEdit});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  
  late TextEditingController _nombreCtrl;
  late TextEditingController _autorCtrl;
  late TextEditingController _calificacionCtrl;
  late TextEditingController _descripcionCtrl;
  
  String _categoriaSeleccionada = 'Software';
  final List<String> _categorias = ['Software', 'Videojuego', 'Inteligencia Artificial', 'Base de Datos', 'Web'];

  @override
  void initState() {
    super.initState();
    _nombreCtrl = TextEditingController(text: widget.projectToEdit?.nombreProyecto ?? '');
    _autorCtrl = TextEditingController(text: widget.projectToEdit?.autor ?? '');
    _calificacionCtrl = TextEditingController(text: widget.projectToEdit != null ? widget.projectToEdit!.calificacion.toString() : '');
    _descripcionCtrl = TextEditingController(text: widget.projectToEdit?.descripcion ?? '');
    if (widget.projectToEdit != null && _categorias.contains(widget.projectToEdit!.categoria)) {
      _categoriaSeleccionada = widget.projectToEdit!.categoria;
    }
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _autorCtrl.dispose();
    _calificacionCtrl.dispose();
    _descripcionCtrl.dispose();
    super.dispose();
  }

  void _saveProject() {
    if (_formKey.currentState!.validate()) {
      final projectProvider = Provider.of<ProjectProvider>(context, listen: false);
      
      final project = ProjectModel(
        id: widget.projectToEdit?.id,
        nombreProyecto: _nombreCtrl.text.trim(),
        categoria: _categoriaSeleccionada,
        autor: _autorCtrl.text.trim(),
        fechaEntrega: DateTime.now().toIso8601String().split('T')[0], // Fecha actual simplificada
        calificacion: double.parse(_calificacionCtrl.text.trim()),
        descripcion: _descripcionCtrl.text.trim(),
      );

      if (widget.projectToEdit == null) {
        projectProvider.addProject(project);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('🎉 Proyecto registrado con éxito'), backgroundColor: Colors.green),
        );
      } else {
        projectProvider.updateProject(project);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('✅ Proyecto actualizado'), backgroundColor: Colors.blue),
        );
      }
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.projectToEdit != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Proyecto' : 'Nuevo Proyecto'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nombreCtrl,
                decoration: const InputDecoration(labelText: 'Nombre del Proyecto', prefixIcon: Icon(Icons.work_outline)),
                validator: (value) => value == null || value.trim().isEmpty ? 'El nombre es obligatorio' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _autorCtrl,
                decoration: const InputDecoration(labelText: 'Autor / Equipo', prefixIcon: Icon(Icons.person_outline)),
                validator: (value) => value == null || value.trim().isEmpty ? 'El autor es obligatorio' : null,
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: _categoriaSeleccionada,
                decoration: const InputDecoration(labelText: 'Categoría', prefixIcon: Icon(Icons.category_outlined)),
                items: _categorias.map((cat) => DropdownMenuItem(value: cat, child: Text(cat))).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _categoriaSeleccionada = val);
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _calificacionCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Calificación (0 - 100)', prefixIcon: Icon(Icons.score)),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) return 'La calificación es obligatoria';
                  final numValue = double.tryParse(value);
                  if (numValue == null) return 'Ingrese un número válido';
                  if (numValue < 0 || numValue > 100) return 'Debe estar entre 0 y 100';
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _descripcionCtrl,
                maxLines: 4,
                decoration: const InputDecoration(labelText: 'Descripción del Proyecto', prefixIcon: Icon(Icons.description_outlined)),
                validator: (value) => value == null || value.trim().isEmpty ? 'La descripción es obligatoria' : null,
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                icon: Icon(isEditing ? Icons.save_as : Icons.check_circle),
                onPressed: _saveProject,
                label: Text(isEditing ? 'Actualizar Proyecto' : 'Guardar Proyecto'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
