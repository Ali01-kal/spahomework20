import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entity/movie_entity.dart';
import '../controller/movie_controller.dart';

class MovieAddScreen extends StatefulWidget {
  const MovieAddScreen({super.key});

  @override
  State<MovieAddScreen> createState() => _MovieAddScreenState();
}

class _MovieAddScreenState extends State<MovieAddScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _yearController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Movie")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: "Title"),
                validator: (v) => v!.isEmpty ? "Enter title" : null,
              ),
              TextFormField(
                controller: _descController,
                decoration: const InputDecoration(labelText: "Description"),
                validator: (v) => v!.isEmpty ? "Enter description" : null,
              ),
              TextFormField(
                controller: _yearController,
                decoration: const InputDecoration(labelText: "Year"),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? "Enter year" : null,
              ),
              const SizedBox(height: 20),
             ElevatedButton(
  onPressed: () {
    if (_formKey.currentState!.validate()) {
      final movie = MovieEntity(
        id: DateTime.now().microsecondsSinceEpoch,
        title: _titleController.text,
        description: _descController.text,
        year: int.parse(_yearController.text),
      );
      // Provider арқылы Controller-ге қосу
      Provider.of<MovieController>(context, listen: false).addMovie(movie);
      Navigator.pop(context); // экраннан шығу
    }
  },
  child: Text("Add Movie"),
)
            ],
          ),
        ),
      ),
    );
  }
}
