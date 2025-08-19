import 'package:floor/floor.dart';
import 'package:mogapayment/Datebase/Entity/Category.dart';

@dao
abstract class CategoryDao {
  @Query('SELECT * FROM Category ORDER BY sort')
  Future<List<Category>> getCategories();

  @Query('SELECT * FROM Category WHERE id = :categoryId')
  Future<Category?> getCategory(String categoryId);

  // لو عاوز تعمل insert/update على أكتر من كاتيجوري
  @Insert(onConflict: OnConflictStrategy.replace)
  Future<void> insertCategories(List<Category> categories);

  @insert
  Future<void> insertCategory(Category category);

  @Query('DELETE FROM Category')
  Future<void> deleteAllCategories();

  // غالباً مش هتحتاجها بعد onConflict:replace
  @Query('DELETE FROM Category WHERE id = :categoryId')
  Future<void> deleteCategoriesIfExist(String categoryId);

  // @Query('DELETE FROM Category WHERE id = :categoryId')
  // Future<void> deleteCategoriesIfExist(String categoryId);
}
