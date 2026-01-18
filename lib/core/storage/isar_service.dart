import 'package:calderys_warehouse_mobile/data/models/auth_local_model.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

class IsarService {
  static Isar? _isar;

  static Future<Isar> get instance async {
    if (_isar != null) return _isar!;

    final dir = await getApplicationDocumentsDirectory();
    _isar = await Isar.open([AuthLocalModelSchema], directory: dir.path);

    return _isar!;
  }
}
