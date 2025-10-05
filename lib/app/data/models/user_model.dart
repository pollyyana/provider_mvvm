import 'dart:convert';

class UserModel {
  final int? id;
  final String name;
  final int age;
  final String? image;
  UserModel({
    this.id,
    required this.name,
    required this.age,
    this.image,
  });

  Map<String, dynamic> toMap() {
    final map = {
      'name': name,
      'age': age,
      'image': image,
    };

    if (id != null) {
      map['id'] = id;
    }

    return map;
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id']?.toInt(),
      name: map['name'] ?? '',
      age: map['age']?.toInt() ?? 0,
      image: map['image'],
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source));
}
