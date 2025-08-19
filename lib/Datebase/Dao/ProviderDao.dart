import 'package:floor/floor.dart';
import 'package:mogapayment/Datebase/Entity/Provider.dart';

@dao
abstract class ProviderDao {
  @Query('SELECT * FROM Provider WHERE categoryId = :id ORDER BY sort')
  Future<List<Provider>> getProviders(String id);

  @Query('SELECT * FROM Provider WHERE id = :id')
  Future<Provider?> getProvider(String id);

  @Query('SELECT * FROM Provider')
  Future<List<Provider>> getAllProviders();

  // Insert or Update لو نفس الـ id موجود
  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertProviders(List<Provider> providers);

  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertProvider(Provider provider);

  @Query('DELETE FROM Provider')
  Future<void> deleteAllProviders();

  @Query('DELETE FROM Provider WHERE id = :id')
  Future<void> deleteProvidersIfExist(String id);

  @Query("UPDATE Provider SET icon = :newValue WHERE id = :providerID")
  Future<void> updateProviderIcon(String newValue, String providerID);
}
