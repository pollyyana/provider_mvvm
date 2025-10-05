import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_example_provider/app/presentation/controller/user_controller.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  File? selectedImage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<UserController>().fetchUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<UserController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Usuários')),
      body: controller.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: controller.users.length,
              itemBuilder: (_, index) {
                final user = controller.users[index];
                return ListTile(
                  leading: user.image != null
                      ? CircleAvatar(
                          backgroundImage: MemoryImage(
                            base64Decode(user.image!),
                          ),
                        )
                      : const CircleAvatar(child: Icon(Icons.person)),
                  title: Text(user.name),
                  subtitle: Text('Idade: ${user.age}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => controller.deleteUser(user.id!),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => _showAddDialog(context),
      ),
    );
  }

  Future<void> _showAddDialog(BuildContext context) async {
    final controller = context.read<UserController>();
    nameController.clear();
    ageController.clear();
    selectedImage = null;

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Adicionar Usuário'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Nome'),
              ),
              TextField(
                controller: ageController,
                decoration: const InputDecoration(labelText: 'Idade'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () async {
                  final image = await controller.pickImage();
                  if (image != null) setState(() => selectedImage = image);
                },
                child: CircleAvatar(
                  radius: 40,
                  backgroundImage: selectedImage != null
                      ? FileImage(selectedImage!)
                      : null,
                  child: selectedImage == null
                      ? const Icon(Icons.camera_alt, size: 30)
                      : null,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () async {
              // Evita async dentro do onPressed do botão do Dialog
              final name = nameController.text;
              final age = int.tryParse(ageController.text);

              if (name.isEmpty || age == null) return; // validação simples

              // Fecha o dialog antes de chamar async
              Navigator.of(context).pop();

              // Agora chama async de forma segura
              await controller.addUser(name, age, selectedImage);
            },
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }
}
