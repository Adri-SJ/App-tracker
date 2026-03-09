import 'package:flutter/material.dart';
import '../models/project_model.dart';

class ProjectDetailScreen extends StatelessWidget {
  final Project project;

  const ProjectDetailScreen({Key? key, required this.project})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(project.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Imagen si existe
            if (project.imageUrl != null)
              Center(
                child: Image.network(
                  project.imageUrl!,
                  height: 200,
                ),
              ),

            const SizedBox(height: 20),

            Text(
              "Descripción",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(project.description),

            const SizedBox(height: 20),

            Text(
              "Progreso: ${project.progress}%",
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}