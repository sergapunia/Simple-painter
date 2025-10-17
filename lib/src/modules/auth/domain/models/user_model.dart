import 'dart:convert';

// Модель юзера. хранится в Firebase в директории Users.
// К юзеру так же привязывается дериктория Galery, в которой хранятся сохранённые изображения

class UserModel {
  final String email;
  final int createDate;
  final String name;
  UserModel({
    required this.email,
    required this.createDate,
    required this.name,
  });

  UserModel copyWith({String? email, int? createDate, String? name}) {
    return UserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      createDate: createDate ?? this.createDate,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'createDate': createDate,
      "name": name,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map["name"] ?? "unnamed",
      email: map['email'] ?? "",
      createDate: map['createDate'] ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'UserModel(email: $email, createDate: $createDate)';

  @override
  bool operator ==(covariant UserModel other) {
    if (identical(this, other)) return true;
    return other.email == email && other.createDate == createDate;
  }

  @override
  int get hashCode => email.hashCode ^ createDate.hashCode;
}
