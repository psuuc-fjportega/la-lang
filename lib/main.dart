import 'package:flutter/material.dart';
import 'package:realm/realm.dart';
import 'shopping_item.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Realm realm;
  late RealmResults<ShoppingItem> shoppingItems;
  TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();

    var config = Configuration.local([ShoppingItem.schema]);
    realm = Realm(config);
    shoppingItems = realm.all<ShoppingItem>();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          leading: const Icon(Icons.check_circle_outline),
          title: const Text('Shopping List'),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: IconButton(
                icon: const Icon(Icons.cleaning_services),
                onPressed: () {
                  setState(() {
                    realm.write(() {
                      shoppingItems.where((item) => item.isSelected).forEach((
                        item,
                      ) {
                        realm.delete(item);
                      });
                    });
                  });
                },
              ),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      TextField(
                        controller: controller,
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            realm.write(() {
                              realm.add(
                                ShoppingItem(
                                  DateTime.now().toString(),
                                  controller.text,
                                  false,
                                ),
                              );
                            });
                            controller.clear();
                          });
                        },
                        child: const Text('Add'),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: shoppingItems.length,
                  itemBuilder: (context, index) {
                    ShoppingItem item = shoppingItems[index];
                    return Card(
                      child: ListTile(
                        title: Text(
                          item.name,
                          style: TextStyle(
                            decoration:
                                item.isSelected
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                          ),
                        ),
                        trailing: Checkbox(
                          value: item.isSelected,
                          onChanged: (bool? value) {
                            setState(() {
                              realm.write(() {
                                item.isSelected = value!;
                              });
                            });
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    realm.close();
    super.dispose();
  }
}
