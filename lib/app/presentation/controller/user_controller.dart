import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:simple_example_provider/app/data/models/user_model.dart';
import 'package:simple_example_provider/app/data/repositories/user_repository.dart';

class UserController extends ChangeNotifier {
  final UserRepository _repository;
  final picker = ImagePicker();

  List<UserModel> users = [];
  bool isLoading = false;

  UserController({required UserRepository repository})
    : _repository = repository;

  // fetchUsers é o método que sincroniza a lista de usuários do backend com a lista do app, garantindo que a UI sempre mostre os dados atualizados.
  Future<void> fetchUsers() async {
    isLoading = true;
    notifyListeners(); // avisa a UI que mudou (mostrar loading)
    try {
      users = await _repository.getUser(); // busca todos os usuários do backend
    } finally {
      isLoading = false;
      notifyListeners(); // avisa a UI que terminou
    }
  }

  Future<void> addUser(String name, int age, [File? imageFile]) async {
    String? base64Image;
    if (imageFile != null) {
      final bytes = await imageFile.readAsBytes();
      base64Image = base64Encode(bytes);
    }
    final user = UserModel(name: name, age: age, image: base64Image);
    await _repository.addUser(user);
    await fetchUsers();
  }

  Future<void> updateUser(UserModel user) async {
    await _repository.updateUser(user);
    await fetchUsers();
  }

  Future<void> deleteUser(int id) async {
    await _repository.deleteUser(id);
    users.removeWhere((usuario) => usuario.id == id);
    notifyListeners();
  }

  Future<File?> pickImage() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    return pickedFile != null ? File(pickedFile.path) : null;
  }
}
