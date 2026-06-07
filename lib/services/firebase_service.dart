import 'package:firebase_database/firebase_database.dart';
import '../models/project_model.dart';

class FirebaseService {
  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref().child('projects');

  Future<void> addProject(ProjectModel project) async {
    final newProjectRef = _dbRef.push();
    await newProjectRef.set(project.toJson());
  }

  Future<void> updateProject(ProjectModel project) async {
    if (project.id != null) {
      await _dbRef.child(project.id!).update(project.toJson());
    }
  }

  Future<void> deleteProject(String id) async {
    await _dbRef.child(id).remove();
  }

  Stream<List<ProjectModel>> getProjectsStream() {
    return _dbRef.onValue.map((event) {
      final List<ProjectModel> projects = [];
      if (event.snapshot.value != null) {
        final Map<dynamic, dynamic> map = event.snapshot.value as Map<dynamic, dynamic>;
        map.forEach((key, value) {
          projects.add(ProjectModel.fromJson(value, key));
        });
      }
      return projects;
    });
  }
}
