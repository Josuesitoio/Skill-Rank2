import 'package:flutter/material.dart';
import '../models/project_model.dart';
import '../services/firebase_service.dart';

class ProjectProvider with ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();
  List<ProjectModel> _projects = [];
  bool _isLoading = false;

  List<ProjectModel> get projects => _projects;
  bool get isLoading => _isLoading;

  ProjectProvider() {
    _listenToProjects();
  }

  void _listenToProjects() {
    _isLoading = true;
    notifyListeners();
    _firebaseService.getProjectsStream().listen((projectList) {
      _projects = projectList;
      _isLoading = false;
      notifyListeners();
    });
  }

  Future<void> addProject(ProjectModel project) async {
    await _firebaseService.addProject(project);
  }

  Future<void> updateProject(ProjectModel project) async {
    await _firebaseService.updateProject(project);
  }

  Future<void> deleteProject(String id) async {
    await _firebaseService.deleteProject(id);
  }
}
