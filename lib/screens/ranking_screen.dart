import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/project_model.dart';
import '../providers/project_provider.dart';

class RankingScreen extends StatelessWidget {
  const RankingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProjectProvider>(context);
    final projects = provider.projects;

    if (provider.isLoading) return const Center(child: CircularProgressIndicator());
    if (projects.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.leaderboard_outlined, size: 80, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            const Text('Aún no hay proyectos para el ranking.', style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    // Calcular datos de ranking
    final sortedProjects = List<ProjectModel>.from(projects)..sort((a, b) => b.calificacion.compareTo(a.calificacion));
    final topProject = sortedProjects.first;
    final top5 = sortedProjects.take(5).toList();
    final double promedio = projects.fold(0.0, (sum, item) => sum + item.calificacion) / projects.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Ranking Académico')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHighlightCard(context, topProject, promedio),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                '🏆 Top 5 Mejores Proyectos',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: Colors.black87),
              ),
            ),
            const SizedBox(height: 16),
            ...top5.asMap().entries.map((entry) => _buildTopCard(context, entry.value, entry.key + 1)),
          ],
        ),
      ),
    );
  }

  Widget _buildHighlightCard(BuildContext context, ProjectModel topProject, double promedio) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [theme.colorScheme.primary, theme.colorScheme.primary.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: theme.colorScheme.primary.withOpacity(0.4), blurRadius: 15, offset: const Offset(0, 8)),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          children: [
            const Icon(Icons.workspace_premium, color: Colors.amber, size: 70),
            const SizedBox(height: 16),
            Text(
              'PROYECTO DESTACADO',
              style: theme.textTheme.labelLarge?.copyWith(color: Colors.white70, letterSpacing: 2),
            ),
            const SizedBox(height: 8),
            Text(
              topProject.nombreProyecto,
              style: theme.textTheme.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            Text(
              'por ${topProject.autor}',
              style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white70),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildMetric('Puntuación', topProject.calificacion.toStringAsFixed(1), true),
                Container(width: 1, height: 40, color: Colors.white30),
                _buildMetric('Promedio Gral', promedio.toStringAsFixed(1), false),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetric(String label, String value, bool isHighlight) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: isHighlight ? Colors.amber : Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }

  Widget _buildTopCard(BuildContext context, ProjectModel project, int rank) {
    Color rankColor;
    Color bgColor;
    
    if (rank == 1) { rankColor = Colors.amber.shade600; bgColor = Colors.amber.shade50; }
    else if (rank == 2) { rankColor = Colors.grey.shade600; bgColor = Colors.grey.shade100; }
    else if (rank == 3) { rankColor = Colors.brown.shade400; bgColor = Colors.brown.shade50; }
    else { rankColor = Theme.of(context).colorScheme.primary; bgColor = Colors.white; }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: rank <= 3 ? 3 : 1,
      color: bgColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: rankColor.withOpacity(0.2),
          ),
          alignment: Alignment.center,
          child: Text('#$rank', style: TextStyle(color: rankColor, fontWeight: FontWeight.bold, fontSize: 16)),
        ),
        title: Text(project.nombreProyecto, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(project.autor, style: TextStyle(color: Colors.grey.shade700)),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: rankColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            project.calificacion.toStringAsFixed(1),
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
