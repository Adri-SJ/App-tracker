import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/project_model.dart';

class ProjectService {

  final String baseUrl =
      "https://69a62206feb94223b31c3b66.mockapi.io/projects";

  // GET
  Future<List<Project>> fetchProjects() async {
    try {
      final response = await http
          .get(Uri.parse(baseUrl))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((json) => Project.fromJson(json)).toList();
      } else {
        throw Exception("Error del servidor (${response.statusCode})");
      }
    } catch (e) {
      throw Exception("No se pudo conectar al servidor");
    }
  }

  // POST
  Future<bool> addProject(Project project) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(project.toJson()),
      ).timeout(const Duration(seconds: 10));

      return response.statusCode == 201;
    } catch (e) {
      return false;
    }
  }
}