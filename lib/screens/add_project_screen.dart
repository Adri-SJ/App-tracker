import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/project_model.dart';
import '../services/project_service.dart';
import '../services/cloudinary_service.dart';

class AddProjectScreen extends StatefulWidget {
  const AddProjectScreen({super.key});

  @override
  State<AddProjectScreen> createState() =>
      _AddProjectScreenState();
}

class _AddProjectScreenState extends State<AddProjectScreen> {
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _progressController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  File? _image;
  bool _isUploading = false;

  Future<void> _pickImage() async {
    final pickedFile =
        await _picker.pickImage(source: ImageSource.camera);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  Future<void> _saveProject() async {
    if (_nameController.text.isEmpty ||
        _descriptionController.text.isEmpty ||
        _progressController.text.isEmpty) {
      return;
    }

    setState(() {
      _isUploading = true;
    });

    String? imageUrl;

    if (_image != null) {
      final cloudinaryService = CloudinaryService();
      imageUrl =
          await cloudinaryService.uploadImage(_image!);
    }

    final newProject = Project(
      id: "", // MockAPI lo genera automáticamente
      name: _nameController.text,
      description: _descriptionController.text,
      progress:
          int.parse(_progressController.text),
      imageUrl: imageUrl,
    );

    final success =
        await ProjectService().addProject(newProject);

    setState(() {
      _isUploading = false;
    });

    if (success) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: const Text("Agregar Proyecto")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [

              TextField(
                controller: _nameController,
                decoration:
                    const InputDecoration(labelText: "Nombre"),
              ),

              const SizedBox(height: 16),

              TextField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                    labelText: "Descripción"),
              ),

              const SizedBox(height: 16),

              TextField(
                controller: _progressController,
                keyboardType: TextInputType.number,
                decoration:
                    const InputDecoration(labelText: "Progreso (%)"),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: _pickImage,
                child: const Text("Tomar Foto"),
              ),

              const SizedBox(height: 20),

              _image != null
                  ? Image.file(_image!, height: 200)
                  : const Text("No hay imagen"),

              const SizedBox(height: 20),

              _isUploading
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _saveProject,
                      child:
                          const Text("Guardar Proyecto"),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}