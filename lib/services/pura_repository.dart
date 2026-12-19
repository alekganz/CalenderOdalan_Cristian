import 'package:pengingat_odalan_pura/models/pura.dart';
import 'package:pengingat_odalan_pura/services/pura_database.dart';

/// Repository sebagai jembatan antara [PuraDatabase] dan layer Provider.
class PuraRepository {
  final PuraDatabase _database;

  PuraRepository({PuraDatabase? database})
      : _database = database ?? PuraDatabase.instance;

  Future<List<Pura>> getAllPura() => _database.getAllPura();

  Future<Pura?> getPuraById(int id) => _database.getPuraById(id);

  Future<int> insertPura(Pura pura) => _database.insertPura(pura);

  Future<int> updatePura(Pura pura) => _database.updatePura(pura);

  Future<int> deletePura(int id) => _database.deletePura(id);
}
