import 'package:floor/floor.dart';
import '../Entity/Service.dart';

@dao
abstract class ServiceDao {
  @Query('SELECT * FROM Service WHERE providerId = :providerID ORDER BY sort')
  Future<List<Service>> getServices(String providerID);

  @Query('SELECT * FROM Service')
  Future<List<Service>> getAllServices();

  // Insert or Update
  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertServices(List<Service> services);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertService(Service service);

  @Query('DELETE FROM Service')
  Future<void> deleteAllServices();

  @Query('SELECT * FROM Service WHERE isFavourite = 1')
  Future<List<Service>> getFavServices();

  @Query('SELECT * FROM Service WHERE id = :serviceID')
  Future<Service?> isFavService(String serviceID);

  @Query('DELETE FROM Service WHERE id = :serviceID')
  Future<void> deleteOneService(String serviceID);

  @Query("UPDATE Service SET isFavourite = :newValue WHERE id = :serviceID")
  Future<void> updateServices(bool newValue, String serviceID);

  @Query("UPDATE Service SET icon = :newValue WHERE providerId = :providerId")
  Future<void> updateServiceIcon(String newValue, String providerId);
}
