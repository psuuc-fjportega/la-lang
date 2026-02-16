import 'package:realm/realm.dart';
part 'shopping_item.realm.dart';

@RealmModel()
class _ShoppingItem {
  @PrimaryKey()
  late String id;
  late String name;
  late bool isSelected;
  
}