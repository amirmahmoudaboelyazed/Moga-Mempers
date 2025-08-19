import 'package:floor/floor.dart';
import 'package:mogapayment/Datebase/Entity/Parameter.dart';

@dao
abstract class ParameterDao {
  @Query('SELECT * FROM Parameter WHERE serviceId = :serviceID')
  Future<List<Parameter>> getParameters(String serviceID);

  @Query('SELECT * FROM Parameter WHERE id = :id')
  Future<Parameter?> getParameter(String id);

  @Query('SELECT * FROM Parameter')
  Future<List<Parameter>> getAllParameters();

  // Insert or Update لو موجود نفس الـ id
  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertParameters(List<Parameter> parameters);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertParameter(Parameter parameter);

  @Query('DELETE FROM Parameter')
  Future<void> deleteAllParameters();

  // ممكن تسيبها لو عندك Use Case تمسح كل Parameters لسيرفيس معين
  @Query('DELETE FROM Parameter WHERE serviceId = :serviceID')
  Future<void> deleteParametersForOneService(String serviceID);
}
