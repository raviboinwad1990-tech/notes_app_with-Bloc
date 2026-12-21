class UserModel {
  int? id;
  String name;
  String mobile;
  String password;

  UserModel({
    this.id,
    required this.name,
    required this.mobile,
    required this.password,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: map['name'],
      mobile: map['mobile'],
      password: map['password'],
    );
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'mobile': mobile, 'password': password};
  }
}
