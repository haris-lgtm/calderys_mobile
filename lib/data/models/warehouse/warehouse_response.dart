class WarehouseResponse {
  final String message;
  final List<Warehouse> data;

  WarehouseResponse({required this.message, required this.data});

  factory WarehouseResponse.fromJson(Map<String, dynamic> json) {
    return WarehouseResponse(
      message: json['message'] ?? '',
      data: json['data'] != null ? List<Warehouse>.from((json['data'] as List).map((e) => Warehouse.fromJson(e))) : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {'message': message, 'data': data.map((e) => e.toJson()).toList()};
  }
}

class Warehouse {
  final int id;
  final String code;
  final String name;
  final String location;
  final String description;
  final String isActive;

  Warehouse({required this.id, required this.code, required this.name, required this.location, required this.description, required this.isActive});

  factory Warehouse.fromJson(Map<String, dynamic> json) {
    return Warehouse(
      id: json['id'] ?? 0,
      code: json['code'] ?? '',
      name: json['name'] ?? '',
      location: json['location'] ?? '',
      description: json['description'] ?? '',
      isActive: json['is_active'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'code': code, 'name': name, 'location': location, 'description': description, 'is_active': isActive};
  }

  bool get isActiveBool => isActive.toLowerCase() == 'active';
}
