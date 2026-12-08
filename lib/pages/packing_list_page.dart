// Packing List Page - Halaman daftar barang bawaan
// Dengan kategori, checklist, dan progress tracking (responsive)

import 'package:flutter/material.dart';
import '../../models/packing_item.dart';
import '../../data/dummy_data.dart';
import '../../widgets/packing_item_tile.dart';
import '../../utils/app_theme.dart';
import '../../utils/responsive.dart';

class PackingListPage extends StatefulWidget {
  final String? tripId;
  final String? tripTitle;

  const PackingListPage({super.key, this.tripId, this.tripTitle});

  @override
  State<PackingListPage> createState() => _PackingListPageState();
}

class _PackingListPageState extends State<PackingListPage> {
  // State untuk packing items (mutable)
  late List<PackingItem> _items;
  String _searchQuery = '';
  String _filterCategory = 'Semua';
  bool _showCheckedOnly = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Copy dummy data untuk bisa di-modify
    _items = dummyPackingItems.map((e) => e.copyWith()).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Filter items
  List<PackingItem> get _filteredItems {
    return _items.where((item) {
      final matchesSearch =
          item.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          item.category.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          (item.notes?.toLowerCase().contains(_searchQuery.toLowerCase()) ??
              false);
      final matchesCategory =
          _filterCategory == 'Semua' || item.category == _filterCategory;
      final matchesChecked = !_showCheckedOnly || item.isChecked;
      return matchesSearch && matchesCategory && matchesChecked;
    }).toList();
  }

  // Group items by category
  Map<String, List<PackingItem>> get _groupedItems {
    final grouped = <String, List<PackingItem>>{};
    for (final item in _filteredItems) {
      grouped.putIfAbsent(item.category, () => []).add(item);
    }
    // Urutkan sesuai kategori standar
    final ordered = <String, List<PackingItem>>{};
    for (final cat in PackingCategory.categories) {
      if (grouped.containsKey(cat)) {
        ordered[cat] = grouped[cat]!;
      }
    }
    return ordered;
  }

  // Toggle check
  void _toggleItem(PackingItem item, bool? checked) {
    setState(() {
      final index = _items.indexWhere((i) => i.id == item.id);
      if (index != -1) {
        _items[index] = item.copyWith(isChecked: checked ?? false);
      }
    });
  }

  // Toggle all in category
  void _toggleCategory(String category, bool checkAll) {
    setState(() {
      for (final item in _items.where((i) => i.category == category)) {
        final index = _items.indexWhere((i) => i.id == item.id);
        if (index != -1) {
          _items[index] = item.copyWith(isChecked: checkAll);
        }
      }
    });
  }

  // Add new item
  void _addItem() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _PackingItemFormBottomSheet(
        onSave: (newItem) {
          setState(() => _items.insert(0, newItem));
        },
      ),
    );
  }

  // Edit item
  void _editItem(PackingItem item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _PackingItemFormBottomSheet(
        initialItem: item,
        onSave: (updatedItem) {
          setState(() {
            final index = _items.indexWhere((i) => i.id == item.id);
            if (index != -1) _items[index] = updatedItem;
          });
        },
      ),
    );
  }

  // Delete item
  void _deleteItem(PackingItem item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Item'),
        content: Text('Hapus "${item.name}" dari packing list?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              setState(() => _items.removeWhere((i) => i.id == item.id));
              Navigator.pop(context);
            },
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  // Clear all checked
  void _clearChecked() {
    final checkedCount = _items.where((i) => i.isChecked).length;
    if (checkedCount == 0) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Item Tercentang'),
        content: Text('Hapus $checkedCount item yang sudah dicentang?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              setState(() => _items.removeWhere((i) => i.isChecked));
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$checkedCount item dihapus')),
              );
            },
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  // Reset all checks
  void _resetAll() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Checklist'),
        content: const Text('Batalkan centang semua item?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              setState(() {
                for (int i = 0; i < _items.length; i++) {
                  _items[i] = _items[i].copyWith(isChecked: false);
                }
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Semua checklist direset')),
              );
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final totalItems = _items.length;
    final checkedItems = _items.where((i) => i.isChecked).length;
    final progress = totalItems > 0 ? checkedItems / totalItems : 0.0;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.tripTitle != null
              ? 'Packing: ${widget.tripTitle}'
              : 'Packing List',
          style: textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
            color: colorScheme.onSurface,
          ),
        ),
        centerTitle: false,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        actions: [
          // Progress indicator di appbar
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '$checkedItems / $totalItems',
                  style: textTheme.labelMedium?.copyWith(
                    color: colorScheme.onPrimaryContainer,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          // ===== PROGRESS BAR =====
          Container(
            padding: EdgeInsets.fromLTRB(
              responsive.pagePadding,
              12,
              responsive.pagePadding,
              16,
            ),
            decoration: BoxDecoration(
              color: colorScheme.surface,
              border: Border(
                bottom: BorderSide(color: colorScheme.outlineVariant),
              ),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Progress Packing',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '${(progress * 100).round()}%',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: colorScheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(5),
                  backgroundColor: colorScheme.surfaceContainerHighest,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),

          // ===== SEARCH & FILTER =====
          Padding(
            padding: EdgeInsets.all(responsive.pagePadding),
            child: Column(
              children: [
                // Search
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Cari barang...',
                    prefixIcon: const Icon(Icons.search_outlined),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear_outlined),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: colorScheme.surfaceContainerHighest.withValues(
                      alpha: 0.5,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  onChanged: (value) => setState(() => _searchQuery = value),
                ),
                const SizedBox(height: 12),
                // Filter chips
                Row(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            _buildFilterChip(
                              'Semua',
                              _filterCategory == 'Semua',
                              () => setState(() => _filterCategory = 'Semua'),
                            ),
                            ...PackingCategory.categories.map(
                              (cat) => _buildFilterChip(
                                cat,
                                _filterCategory == cat,
                                () => setState(() => _filterCategory = cat),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Checked only toggle
                    FilterChip(
                      label: const Text('Tercentang'),
                      selected: _showCheckedOnly,
                      onSelected: (v) => setState(() => _showCheckedOnly = v),
                      selectedColor: colorScheme.primaryContainer,
                      labelStyle: textTheme.labelSmall?.copyWith(
                        color: _showCheckedOnly
                            ? colorScheme.onPrimaryContainer
                            : colorScheme.onSurfaceVariant,
                        fontWeight: _showCheckedOnly
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ===== LIST =====
          Expanded(
            child: _filteredItems.isEmpty
                ? _buildEmptyState(responsive)
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    itemCount: _groupedItems.length,
                    itemBuilder: (context, categoryIndex) {
                      final category = _groupedItems.keys.elementAt(
                        categoryIndex,
                      );
                      final catItems = _groupedItems[category]!;
                      final catChecked = catItems
                          .where((i) => i.isChecked)
                          .length;
                      final catTotal = catItems.length;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Category Header
                          PackingCategoryHeader(
                            category: category,
                            totalItems: catTotal,
                            checkedItems: catChecked,
                            onToggleAll: catTotal > 0 && catChecked != catTotal
                                ? () => _toggleCategory(category, true)
                                : (catChecked > 0
                                      ? () => _toggleCategory(category, false)
                                      : null),
                          ),
                          // Items
                          ...catItems.map(
                            (item) => PackingItemTile(
                              item: item,
                              onChanged: (checked) =>
                                  _toggleItem(item, checked),
                              onEdit: () => _editItem(item),
                              onDelete: () => _deleteItem(item),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),

      // ===== FLOATING ACTION BUTTONS =====
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Reset button
          FloatingActionButton.extended(
            heroTag: 'reset',
            onPressed: _resetAll,
            icon: const Icon(Icons.refresh_outlined),
            label: const Text('Reset'),
            backgroundColor: colorScheme.secondaryContainer,
            foregroundColor: colorScheme.onSecondaryContainer,
          ),
          const SizedBox(height: 12),
          // Add button
          FloatingActionButton.extended(
            heroTag: 'add',
            onPressed: _addItem,
            icon: const Icon(Icons.add_outlined),
            label: const Text('Tambah Item'),
          ),
          const SizedBox(height: 12),
          // Clear checked button
          if (_items.any((i) => i.isChecked))
            FloatingActionButton.extended(
              heroTag: 'clear',
              onPressed: _clearChecked,
              icon: const Icon(Icons.delete_sweep_outlined),
              label: const Text('Hapus Tercentang'),
              backgroundColor: colorScheme.errorContainer,
              foregroundColor: colorScheme.onErrorContainer,
            ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool selected, VoidCallback onTap) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        selectedColor: colorScheme.primaryContainer,
        labelStyle: textTheme.labelSmall?.copyWith(
          color: selected
              ? colorScheme.onPrimaryContainer
              : colorScheme.onSurfaceVariant,
          fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: selected ? colorScheme.primary : colorScheme.outlineVariant,
          ),
        ),
        backgroundColor: colorScheme.surfaceContainerHighest.withValues(
          alpha: 0.5,
        ),
        showCheckmark: false,
      ),
    );
  }

  Widget _buildEmptyState(Responsive responsive) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(responsive.pagePadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              _searchQuery.isNotEmpty || _filterCategory != 'Semua'
                  ? Icons.search_off_outlined
                  : Icons.backpack_outlined,
              size: responsive.isDesktop ? 100 : 80,
              color: colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              _searchQuery.isNotEmpty || _filterCategory != 'Semua'
                  ? 'Tidak ada item ditemukan'
                  : 'Packing List Kosong',
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _searchQuery.isNotEmpty || _filterCategory != 'Semua'
                  ? 'Coba ubah pencarian atau filter'
                  : 'Mulai tambahkan barang bawaan\nuntuk perjalananmu',
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            (_searchQuery.isNotEmpty || _filterCategory != 'Semua')
                ? FilledButton.icon(
                    onPressed: () {
                      _searchController.clear();
                      setState(() {
                        _searchQuery = '';
                        _filterCategory = 'Semua';
                      });
                    },
                    icon: const Icon(Icons.refresh_outlined),
                    label: const Text('Reset Filter'),
                  )
                : FilledButton.icon(
                    onPressed: _addItem,
                    icon: const Icon(Icons.add_outlined),
                    label: const Text('Tambah Item Pertama'),
                  ),
          ],
        ),
      ),
    );
  }
}

// Bottom Sheet Form untuk Packing Item
class _PackingItemFormBottomSheet extends StatefulWidget {
  final PackingItem? initialItem;
  final Function(PackingItem) onSave;

  const _PackingItemFormBottomSheet({this.initialItem, required this.onSave});

  @override
  State<_PackingItemFormBottomSheet> createState() =>
      _PackingItemFormBottomSheetState();
}

class _PackingItemFormBottomSheetState
    extends State<_PackingItemFormBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _notesController;
  late String _selectedCategory;
  late int _quantity;

  @override
  void initState() {
    super.initState();
    final item = widget.initialItem;
    _nameController = TextEditingController(text: item?.name ?? '');
    _notesController = TextEditingController(text: item?.notes ?? '');
    _selectedCategory = item?.category ?? PackingCategory.categories.first;
    _quantity = item?.quantity ?? 1;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final item = PackingItem(
      id:
          widget.initialItem?.id ??
          'pi_${DateTime.now().millisecondsSinceEpoch}',
      name: _nameController.text.trim(),
      category: _selectedCategory,
      quantity: _quantity,
      notes: _notesController.text.trim().isEmpty
          ? null
          : _notesController.text.trim(),
    );

    widget.onSave(item);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isEdit = widget.initialItem != null;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: responsive.pagePadding,
        right: responsive.pagePadding,
        top: 24,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  isEdit ? 'Edit Item' : 'Tambah Item',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_outlined),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nama Barang *',
                prefixIcon: Icon(Icons.inventory_2_outlined),
                hintText: 'Contoh: Kaos, Charger, Paspor',
              ),
              validator: (v) =>
                  v?.trim().isEmpty == true ? 'Nama tidak boleh kosong' : null,
              textCapitalization: TextCapitalization.words,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _selectedCategory,
              decoration: const InputDecoration(
                labelText: 'Kategori *',
                prefixIcon: Icon(Icons.category_outlined),
              ),
              items: PackingCategory.categories
                  .map(
                    (cat) => DropdownMenuItem(
                      value: cat,
                      child: Row(
                        children: [
                          Icon(
                            PackingCategory.getIcon(cat),
                            size: 18,
                            color: PackingCategory.getColor(cat),
                          ),
                          const SizedBox(width: 8),
                          Text(cat),
                        ],
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => _selectedCategory = v!),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    initialValue: _quantity.toString(),
                    decoration: const InputDecoration(
                      labelText: 'Jumlah *',
                      prefixIcon: Icon(Icons.numbers_outlined),
                    ),
                    keyboardType: TextInputType.number,
                    onChanged: (v) => _quantity = int.tryParse(v) ?? 1,
                    validator: (v) {
                      final q = int.tryParse(v ?? '');
                      if (q == null || q < 1) return 'Minimal 1';
                      return null;
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Catatan (opsional)',
                prefixIcon: Icon(Icons.note_outlined),
                hintText: 'Contoh: Bahan quick-dry, warna gelap',
              ),
              maxLines: 2,
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text('Batal'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: _save,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(isEdit ? 'Simpan' : 'Tambah'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
