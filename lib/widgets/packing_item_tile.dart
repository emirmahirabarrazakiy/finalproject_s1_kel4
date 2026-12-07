// Widget item packing list dengan checkbox
// Mendukung kategori, quantity, dan notes

import 'package:flutter/material.dart';
import '../models/packing_item.dart';

class PackingItemTile extends StatelessWidget {
  final PackingItem item;
  final ValueChanged<bool?>? onChanged;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final bool showCategory;
  final bool showQuantity;
  final bool showNotes;

  const PackingItemTile({
    super.key,
    required this.item,
    this.onChanged,
    this.onEdit,
    this.onDelete,
    this.showCategory = true,
    this.showQuantity = true,
    this.showNotes = true,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final categoryColor = PackingCategory.getColor(item.category);
    final categoryIcon = PackingCategory.getIcon(item.category);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      elevation: 0,
      color: colorScheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: InkWell(
        onTap: onEdit,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // ===== CHECKBOX =====
              Checkbox(
                value: item.isChecked,
                onChanged: onChanged,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                side: BorderSide(
                  color: item.isChecked ? colorScheme.primary : colorScheme.outline,
                  width: 2,
                ),
                activeColor: colorScheme.primary,
                checkColor: colorScheme.onPrimary,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              const SizedBox(width: 8),

              // ===== CATEGORY ICON =====
              if (showCategory)
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: categoryColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(categoryIcon, size: 20, color: categoryColor),
                ),

              if (showCategory) const SizedBox(width: 12),

              // ===== MAIN CONTENT =====
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nama item & quantity
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.name,
                            style: textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                              decoration: item.isChecked ? TextDecoration.lineThrough : null,
                              color: item.isChecked
                                  ? colorScheme.onSurfaceVariant
                                  : colorScheme.onSurface,
                            ),
                          ),
                        ),
                        if (showQuantity && item.quantity > 1)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: colorScheme.secondaryContainer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'x${item.quantity}',
                              style: textTheme.labelSmall?.copyWith(
                                color: colorScheme.onSecondaryContainer,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),

                    // Category label
                    if (showCategory) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.category_outlined,
                            size: 12,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            item.category,
                            style: textTheme.labelSmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],

                    // Notes
                    if (showNotes && item.notes != null && item.notes!.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.note_alt_outlined,
                            size: 12,
                            color: colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              item.notes!,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),

              // ===== ACTION BUTTONS =====
              if (onEdit != null || onDelete != null)
                PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'edit') onEdit?.call();
                    if (value == 'delete') onDelete?.call();
                  },
                  itemBuilder: (context) => [
                    if (onEdit != null)
                      const PopupMenuItem(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(Icons.edit_outlined, size: 18),
                            SizedBox(width: 8),
                            Text('Edit'),
                          ],
                        ),
                      ),
                    if (onDelete != null)
                      const PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(Icons.delete_outline, size: 18, color: Colors.red),
                            SizedBox(width: 8),
                            Text('Hapus', style: TextStyle(color: Colors.red)),
                          ],
                        ),
                      ),
                  ],
                  icon: Icon(
                    Icons.more_vert,
                    color: colorScheme.onSurfaceVariant,
                  ),
                  tooltip: 'Opsi',
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget untuk header kategori packing list
class PackingCategoryHeader extends StatelessWidget {
  final String category;
  final int totalItems;
  final int checkedItems;
  final VoidCallback? onToggleAll;

  const PackingCategoryHeader({
    super.key,
    required this.category,
    required this.totalItems,
    required this.checkedItems,
    this.onToggleAll,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final categoryColor = PackingCategory.getColor(category);
    final categoryIcon = PackingCategory.getIcon(category);
    final isAllChecked = totalItems > 0 && checkedItems == totalItems;

    return Container(
      margin: const EdgeInsets.only(top: 16, bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: categoryColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: categoryColor.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          // Category icon
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: categoryColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(categoryIcon, size: 22, color: categoryColor),
          ),
          const SizedBox(width: 12),
          // Category name
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: categoryColor,
                  ),
                ),
                Text(
                  '$checkedItems dari $totalItems item',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          // Progress indicator
          SizedBox(
            width: 48,
            height: 48,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: totalItems > 0 ? checkedItems / totalItems : 0,
                  strokeWidth: 3,
                  backgroundColor: categoryColor.withValues(alpha: 0.2),
                  valueColor: AlwaysStoppedAnimation<Color>(categoryColor),
                ),
                Text(
                  totalItems > 0 ? '${((checkedItems / totalItems) * 100).round()}%' : '0%',
                  style: textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: categoryColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Toggle all button
          if (onToggleAll != null)
            IconButton(
              onPressed: onToggleAll,
              icon: Icon(
                isAllChecked ? Icons.check_box : Icons.check_box_outline_blank,
                color: categoryColor,
              ),
              tooltip: isAllChecked ? 'Batalkan semua' : 'Centang semua',
            ),
        ],
      ),
    );
  }
}

// Widget summary packing list (untuk ringkasan di My Trip)
class PackingSummaryCard extends StatelessWidget {
  final List<PackingItem> items;
  final VoidCallback? onViewAll;

  const PackingSummaryCard({
    super.key,
    required this.items,
    this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    // Group by category
    final Map<String, List<PackingItem>> grouped = {};
    for (final item in items) {
      grouped.putIfAbsent(item.category, () => []).add(item);
    }

    final totalItems = items.length;
    final checkedItems = items.where((i) => i.isChecked).length;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Packing List',
                  style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
                if (onViewAll != null)
                  TextButton(
                    onPressed: onViewAll,
                    child: const Text('Lihat Semua'),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            // Overall progress
            Row(
              children: [
                Expanded(
                  child: LinearProgressIndicator(
                    value: totalItems > 0 ? checkedItems / totalItems : 0,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
                    backgroundColor: colorScheme.surfaceContainerHighest,
                    valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '$checkedItems / $totalItems',
                  style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Categories preview
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: grouped.entries.map((entry) {
                final category = entry.key;
                final catItems = entry.value;
                final catChecked = catItems.where((i) => i.isChecked).length;
                final catColor = PackingCategory.getColor(category);
                final catIcon = PackingCategory.getIcon(category);

                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: catColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: catColor.withValues(alpha: 0.3)),
                  ),
                  child: Column(
                    children: [
                      Icon(catIcon, size: 24, color: catColor),
                      const SizedBox(height: 6),
                      Text(
                        category,
                        style: textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: catColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$catChecked / ${catItems.length}',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}