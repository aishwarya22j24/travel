import 'package:material_ui/material_ui.dart';

import '../models/packing_category.dart';
import '../models/packing_checklist_item.dart';
import '../theme/app_theme.dart';

class MyPackingListScreen extends StatelessWidget {
  const MyPackingListScreen({
    required this.items,
    required this.onStartPacking,
    required this.onAddCustomItem,
    required this.onEditItem,
    required this.onRemoveItem,
    required this.onRestoreItem,
    required this.onToggleItem,
    required this.onReset,
    super.key,
  });

  final List<PackingChecklistItem> items;
  final VoidCallback onStartPacking;
  final bool Function(String name, PackingCategory category) onAddCustomItem;
  final bool Function(
    String originalName,
    String name,
    PackingCategory category,
  )
  onEditItem;
  final int? Function(PackingChecklistItem item) onRemoveItem;
  final bool Function(PackingChecklistItem item, int originalIndex)
  onRestoreItem;
  final ValueChanged<String> onToggleItem;
  final VoidCallback onReset;

  Future<void> _promptForCustomItem(BuildContext context) async {
    final item = await showDialog<_ChecklistItemDetails>(
      context: context,
      builder: (context) => const _ChecklistItemDialog(
        title: 'Add a custom item',
        submitLabel: 'Add item',
        initialName: '',
      ),
    );

    if (item == null || !context.mounted) return;
    if (!onAddCustomItem(item.name, item.category)) {
      _showDuplicateMessage(context);
    }
  }

  Future<void> _promptToEditItem(
    BuildContext context,
    PackingChecklistItem item,
  ) async {
    final updatedItem = await showDialog<_ChecklistItemDetails>(
      context: context,
      builder: (context) => _ChecklistItemDialog(
        title: 'Edit clothing item',
        submitLabel: 'Save changes',
        initialName: item.name,
        initialCategory: item.category,
      ),
    );

    if (updatedItem == null || !context.mounted) return;
    if (!onEditItem(item.name, updatedItem.name, updatedItem.category)) {
      _showDuplicateMessage(context);
    }
  }

  void _showDuplicateMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('An item with that name is already added.')),
    );
  }

  void _removeChecklistItem(BuildContext context, PackingChecklistItem item) {
    final originalIndex = onRemoveItem(item);
    if (originalIndex == null || !context.mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.removeCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text('${item.name} removed from your list.'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            if (!onRestoreItem(item, originalIndex)) {
              messenger.showSnackBar(
                const SnackBar(
                  content: Text(
                    'This item could not be restored because its name is '
                    'already in your list.',
                  ),
                ),
              );
            }
          },
        ),
      ),
    );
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

  Widget _checklistTile(BuildContext context, PackingChecklistItem item) {
    return CheckboxListTile(
      key: ValueKey('checklist-item-${item.name}'),
      value: item.isChecked,
      onChanged: (_) => onToggleItem(item.name),
      title: Text(item.name),
      subtitle: Text(item.description),
      controlAffinity: ListTileControlAffinity.leading,
      secondary: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            key: ValueKey('edit-checklist-item-${item.name}'),
            tooltip: 'Edit item',
            onPressed: () => _promptToEditItem(context, item),
            icon: const Icon(Icons.edit_outlined),
          ),
          IconButton(
            key: ValueKey('remove-checklist-item-${item.name}'),
            tooltip: 'Remove item',
            onPressed: () => _removeChecklistItem(context, item),
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),
    );
  }

  Widget _progressSummary(BuildContext context) {
    final packedCount = items.where((item) => item.isChecked).length;
    final progress = items.isEmpty ? 0.0 : packedCount / items.length;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.lg,
            0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      '$packedCount of ${items.length} items packed',
                      key: const ValueKey('packed-item-count'),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  Text(
                    '${(progress * 100).round()}%',
                    key: const ValueKey('packed-item-percentage'),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              LinearProgressIndicator(
                key: const ValueKey('packed-item-progress'),
                value: progress,
                minHeight: 6,
              ),
            ],
          ),
        ),
      ),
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
      body: Column(
        children: [
          _progressSummary(context),
          Expanded(
            child: items.isEmpty
                ? Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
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
                    child: _ChecklistItemsBrowser(
                      items: items,
                      itemBuilder: (context, item) =>
                          _checklistTile(context, item),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

enum _ChecklistItemFilter { all, packed, unpacked }

class _ChecklistItemsBrowser extends StatefulWidget {
  const _ChecklistItemsBrowser({
    required this.items,
    required this.itemBuilder,
  });

  final List<PackingChecklistItem> items;
  final Widget Function(BuildContext context, PackingChecklistItem item)
  itemBuilder;

  @override
  State<_ChecklistItemsBrowser> createState() => _ChecklistItemsBrowserState();
}

class _ChecklistItemsBrowserState extends State<_ChecklistItemsBrowser> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  _ChecklistItemFilter _filter = _ChecklistItemFilter.all;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<PackingChecklistItem> get _filteredItems {
    final normalizedQuery = _searchQuery.trim().toLowerCase();
    return widget.items.where((item) {
      final matchesQuery =
          normalizedQuery.isEmpty ||
          item.name.toLowerCase().contains(normalizedQuery);
      final matchesFilter =
          _filter == _ChecklistItemFilter.all ||
          (_filter == _ChecklistItemFilter.packed && item.isChecked) ||
          (_filter == _ChecklistItemFilter.unpacked && !item.isChecked);
      return matchesQuery && matchesFilter;
    }).toList();
  }

  void _clearSearchAndFilters() {
    _searchController.clear();
    setState(() {
      _searchQuery = '';
      _filter = _ChecklistItemFilter.all;
    });
  }

  Widget _searchAndFilters(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                key: const ValueKey('packing-item-search'),
                controller: _searchController,
                onChanged: (value) => setState(() => _searchQuery = value),
                decoration: InputDecoration(
                  labelText: 'Search clothing',
                  hintText: 'Search by item name',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchQuery.isEmpty
                      ? null
                      : IconButton(
                          key: const ValueKey('clear-packing-item-search'),
                          tooltip: 'Clear search',
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _searchQuery = '');
                          },
                          icon: const Icon(Icons.clear),
                        ),
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              SegmentedButton<_ChecklistItemFilter>(
                key: const ValueKey('packing-item-filters'),
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment(
                    value: _ChecklistItemFilter.all,
                    label: Text('All'),
                  ),
                  ButtonSegment(
                    value: _ChecklistItemFilter.packed,
                    label: Text('Packed'),
                  ),
                  ButtonSegment(
                    value: _ChecklistItemFilter.unpacked,
                    label: Text('Unpacked'),
                  ),
                ],
                selected: {_filter},
                onSelectionChanged: (selection) {
                  setState(() => _filter = selection.first);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _noResults(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'No items match your search or filter.',
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            TextButton(
              key: const ValueKey('clear-packing-filters'),
              onPressed: _clearSearchAndFilters,
              child: const Text('Clear search and filters'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleItems = _filteredItems;

    return Column(
      children: [
        _searchAndFilters(context),
        Expanded(
          child: visibleItems.isEmpty
              ? _noResults(context)
              : Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 640),
                    child: ListView(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      children: [
                        for (final category in PackingCategory.values)
                          if (visibleItems.any(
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
                            for (final item in visibleItems.where(
                              (item) => item.category == category,
                            ))
                              widget.itemBuilder(context, item),
                          ],
                      ],
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}

class _ChecklistItemDialog extends StatefulWidget {
  const _ChecklistItemDialog({
    required this.title,
    required this.submitLabel,
    required this.initialName,
    this.initialCategory,
  });

  final String title;
  final String submitLabel;
  final String initialName;
  final PackingCategory? initialCategory;

  @override
  State<_ChecklistItemDialog> createState() => _ChecklistItemDialogState();
}

class _ChecklistItemDialogState extends State<_ChecklistItemDialog> {
  final _formKey = GlobalKey<FormState>();
  final _categoryFieldKey = GlobalKey<FormFieldState<PackingCategory>>();
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialName);
  }

  void _submit(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;
    final category = _categoryFieldKey.currentState!.value;
    if (category == null) return;
    Navigator.of(context)
        .pop(_ChecklistItemDetails(_controller.text.trim(), category));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              key: const ValueKey('packing-item-name'),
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
              initialValue: widget.initialCategory,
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
          key: const ValueKey('cancel-packing-item-dialog'),
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          key: const ValueKey('submit-packing-item-dialog'),
          onPressed: () => _submit(context),
          child: Text(widget.submitLabel),
        ),
      ],
    );
  }
}

class _ChecklistItemDetails {
  const _ChecklistItemDetails(this.name, this.category);

  final String name;
  final PackingCategory category;
}
