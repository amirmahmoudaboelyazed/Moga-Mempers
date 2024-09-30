import 'package:floor/floor.dart';
import 'package:mogapayment/Datebase/Entity/Category.dart';

@dao
abstract class CategoryDao {
  @Query('SELECT * FROM Category ORDER BY sort')
  Future<List<Category>> getCategories();

  @Query('SELECT * FROM Category WHERE id = :categoryId')
  Future<Category?> getCategory(String categoryId);

  @insert
  Future<void> insertCategories(List<Category> categories);

  @insert
  Future<void> insertCategory(Category category);

  @Query('DELETE FROM Category')
  Future<void> deleteAllCategories();

  @Query('DELETE FROM Category WHERE id = :categoryId')
  Future<void> deleteCategoriesIfExist(String categoryId);
}
