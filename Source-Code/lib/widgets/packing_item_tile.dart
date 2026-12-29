import 'package:material_ui/material_ui.dart';

import '../models/packing_item.dart';

class PackingItemTile extends StatelessWidget {
  const PackingItemTile({required this.item, super.key});

  final PackingItem item;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(child: Icon(item.icon)),
        title: Text(item.name),
        subtitle: Text(item.description),
      ),
    );
  }
}
