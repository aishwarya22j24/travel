import 'package:material_ui/material_ui.dart';

import '../models/packing_category.dart';
import '../models/packing_checklist_item.dart';
import '../theme/app_theme.dart';

class MyPackingListScreen extends StatelessWidget {
  const MyPackingListScreen({
    required this.items,
    required this.onStartPacking,
    required this.onAddCustomItem,
    required this.onToggleItem,
    required this.onReset,
    super.key,
  });

  final List<PackingChecklistItem> items;
  final VoidCallback onStartPacking;
  final bool Function(String name, PackingCategory category) onAddCustomItem;
  final ValueChanged<String> onToggleItem;
  final VoidCallback onReset;

  Future<void> _promptForCustomItem(BuildContext context) async {
    final item = await showDialog<_CustomChecklistItem>(
      context: context,
      builder: (context) => const _CustomChecklistItemDialog(),
    );

    if (item == null || !context.mounted) return;
    if (!onAddCustomItem(item.name, item.category)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('An item with that name is already added.'),
        ),
      );
    }
  }

  Future<void> _confirmReset(BuildContext context) async {
    final shouldReset = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset packing checklist?'),
        content: const Text(
          'This removes generated recommendations and your custom items.',
        ),
        actions: [
          TextButton(
            key: const ValueKey('cancel-checklist-reset'),
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            key: const ValueKey('confirm-checklist-reset'),
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (shouldReset == true) onReset();
  }

  Widget _checklistTile(PackingChecklistItem item) {
    return CheckboxListTile(
      key: ValueKey('checklist-item-${item.name}'),
      value: item.isChecked,
      onChanged: (_) => onToggleItem(item.name),
      title: Text(item.name),
      subtitle: Text(item.isCustom ? 'Custom item' : item.description),
      controlAffinity: ListTileControlAffinity.leading,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Packing List'),
        actions: [
          IconButton(
            key: const ValueKey('add-custom-checklist-item'),
            tooltip: 'Add custom item',
            onPressed: () => _promptForCustomItem(context),
            icon: const Icon(Icons.add),
          ),
          if (items.isNotEmpty)
            IconButton(
              key: const ValueKey('reset-checklist'),
              tooltip: 'Reset checklist',
              onPressed: () => _confirmReset(context),
              icon: const Icon(Icons.delete_outline),
            ),
        ],
      ),
      body: items.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.backpack_outlined, size: 64),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'Your list is ready to start',
                      style: Theme.of(context).textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Choose a trail temperature to generate your checklist.',
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    FilledButton.icon(
                      onPressed: onStartPacking,
                      icon: const Icon(Icons.terrain),
                      label: const Text('Start Packing'),
                    ),
                  ],
                ),
              ),
            )
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.lg,
                        AppSpacing.lg,
                        0,
                      ),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '${items.where((item) => item.isChecked).length} of '
                          '${items.length} items packed',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        children: [
                          for (final category in PackingCategory.values)
                            if (items.any(
                              (item) => item.category == category,
                            )) ...[
                              const SizedBox(height: AppSpacing.md),
                              Text(
                                category.label,
                                key: ValueKey(
                                  'checklist-category-${category.id}',
                                ),
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              for (final item in items.where(
                                (item) => item.category == category,
                              ))
                                _checklistTile(item),
                            ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class _CustomChecklistItemDialog extends StatefulWidget {
  const _CustomChecklistItemDialog();

  @override
  State<_CustomChecklistItemDialog> createState() =>
      _CustomChecklistItemDialogState();
}

class _CustomChecklistItemDialogState
    extends State<_CustomChecklistItemDialog> {
  final _formKey = GlobalKey<FormState>();
  final _categoryFieldKey = GlobalKey<FormFieldState<PackingCategory>>();
  final _controller = TextEditingController();

  void _submit(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;
    final category = _categoryFieldKey.currentState!.value;
    if (category == null) return;
    Navigator.of(context)
        .pop(_CustomChecklistItem(_controller.text.trim(), category));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add a custom item'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              key: const ValueKey('custom-item-name'),
              controller: _controller,
              autofocus: true,
              textInputAction: TextInputAction.done,
              decoration: const InputDecoration(labelText: 'Item name'),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Enter an item name'
                  : null,
              onFieldSubmitted: (_) => _submit(context),
            ),
            const SizedBox(height: AppSpacing.md),
            DropdownButtonFormField<PackingCategory>(
              key: _categoryFieldKey,
              initialValue: null,
              decoration: const InputDecoration(labelText: 'Category'),
              items: [
                for (final category in PackingCategory.values)
                  DropdownMenuItem(
                    value: category,
                    child: Text(category.label),
                  ),
              ],
              onChanged: (_) {},
              validator: (category) =>
                  category == null ? 'Choose a category' : null,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const ValueKey('submit-custom-checklist-item'),
          onPressed: () => _submit(context),
          child: const Text('Add item'),
        ),
      ],
    );
  }
}

class _CustomChecklistItem {
  const _CustomChecklistItem(this.name, this.category);

  final String name;
  final PackingCategory category;
}
