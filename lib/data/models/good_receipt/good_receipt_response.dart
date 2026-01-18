class GoodsReceiptResponse {
  final String message;
  final List<GoodsReceipt> data;
  final Meta meta;

  GoodsReceiptResponse({required this.message, required this.data, required this.meta});

  factory GoodsReceiptResponse.fromJson(Map<String, dynamic> json) {
    return GoodsReceiptResponse(
      message: json['message'],
      data: (json['data'] as List<dynamic>).map((e) => GoodsReceipt.fromJson(e)).toList(),
      meta: Meta.fromJson(json['meta']),
    );
  }
}

class GoodsReceipt {
  final int id;
  final String receiptNumber;
  final DateTime receiptDate;
  final int itemId;
  final int qty;
  final int unitId;
  final int binId;
  final int userId;
  final DateTime createdAt;
  final DateTime updatedAt;

  final String itemCode;
  final String itemName;
  final String unitName;

  final Item item;
  final Bin bin;
  final User user;
  final Unit unit;

  GoodsReceipt({
    required this.id,
    required this.receiptNumber,
    required this.receiptDate,
    required this.itemId,
    required this.qty,
    required this.unitId,
    required this.binId,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    required this.itemCode,
    required this.itemName,
    required this.unitName,
    required this.item,
    required this.bin,
    required this.user,
    required this.unit,
  });

  factory GoodsReceipt.fromJson(Map<String, dynamic> json) {
    return GoodsReceipt(
      id: json['id'],
      receiptNumber: json['receipt_number'],
      receiptDate: DateTime.parse(json['receipt_date']),
      itemId: json['item_id'],
      qty: json['qty'],
      unitId: json['unit_id'],
      binId: json['bin_id'],
      userId: json['user_id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      itemCode: json['item_code'],
      itemName: json['item_name'],
      unitName: json['unit_name'],
      item: Item.fromJson(json['item']),
      bin: Bin.fromJson(json['bin']),
      user: User.fromJson(json['user']),
      unit: Unit.fromJson(json['unit']),
    );
  }
}

class Item {
  final int id;
  final String code;
  final String name;
  final int unitId;
  final int? categoryId;
  final int typeId;

  Item({required this.id, required this.code, required this.name, required this.unitId, this.categoryId, required this.typeId});

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'],
      code: json['code'],
      name: json['name'],
      unitId: json['unit_id'],
      categoryId: json['category_id'],
      typeId: json['type_id'],
    );
  }
}

class Bin {
  final int id;
  final int warehouseId;
  final String code;
  final String name;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Warehouse warehouse;

  Bin({
    required this.id,
    required this.warehouseId,
    required this.code,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    required this.warehouse,
  });

  factory Bin.fromJson(Map<String, dynamic> json) {
    return Bin(
      id: json['id'],
      warehouseId: json['warehouse_id'],
      code: json['code'],
      name: json['name'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      warehouse: Warehouse.fromJson(json['warehouse']),
    );
  }
}

class Warehouse {
  final int id;
  final String code;
  final String name;
  final String location;
  final String description;
  final String isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  Warehouse({
    required this.id,
    required this.code,
    required this.name,
    required this.location,
    required this.description,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Warehouse.fromJson(Map<String, dynamic> json) {
    return Warehouse(
      id: json['id'],
      code: json['code'],
      name: json['name'],
      location: json['location'],
      description: json['description'],
      isActive: json['is_active'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}

class User {
  final int id;
  final String userName;
  final String phone;
  final String name;
  final String email;
  final String role;

  User({required this.id, required this.userName, required this.phone, required this.name, required this.email, required this.role});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(id: json['id'], userName: json['user_name'], phone: json['phone'], name: json['name'], email: json['email'], role: json['role']);
  }
}

class Unit {
  final int id;
  final String name;
  final DateTime createdAt;
  final DateTime updatedAt;

  Unit({required this.id, required this.name, required this.createdAt, required this.updatedAt});

  factory Unit.fromJson(Map<String, dynamic> json) {
    return Unit(id: json['id'], name: json['name'], createdAt: DateTime.parse(json['created_at']), updatedAt: DateTime.parse(json['updated_at']));
  }
}

class Meta {
  final int currentPage;
  final int perPage;
  final int total;
  final int lastPage;

  Meta({required this.currentPage, required this.perPage, required this.total, required this.lastPage});

  factory Meta.fromJson(Map<String, dynamic> json) {
    return Meta(currentPage: json['current_page'], perPage: json['per_page'], total: json['total'], lastPage: json['last_page']);
  }
}
