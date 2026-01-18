class UserModel {
  final int id;
  final String userName;
  final String name;
  final String email;
  final String role;
  final int warehouseId;

  UserModel({required this.id, required this.userName, required this.name, required this.email, required this.role, required this.warehouseId});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      userName: json['user_name'],
      name: json['name'],
      email: json['email'],
      role: json['role'],
      warehouseId: json['warehouse_id'] ?? 0,
    );
  }
}
