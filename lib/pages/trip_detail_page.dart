// Trip Detail Page - Halaman detail perjalanan
// Menampilkan itinerary harian, budget, dan packing list summary (responsive)

import 'package:flutter/material.dart';
import '../../models/trip.dart';
import '../../models/packing_item.dart';
import '../../data/dummy_data.dart';
import '../../widgets/trip_card.dart';
import '../../widgets/budget_card.dart';
import '../../utils/app_theme.dart';
import '../../utils/responsive.dart';
import 'packing_list_page.dart';

class TripDetailPage extends StatefulWidget {
  final Trip trip;
  final Function(Trip) onUpdate;
  final Function(String) onDelete;

  const TripDetailPage({
    super.key,
    required this.trip,
    required this.onUpdate,
    required this.onDelete,
  });

  @override
  State<TripDetailPage> createState() => _TripDetailPageState();
}

class _TripDetailPageState extends State<TripDetailPage> {
  late Trip _trip;
  int _selectedDayIndex = 0;

  @override
  void initState() {
    super.initState();
    _trip = widget.trip;
    // Default ke hari pertama
    _selectedDayIndex = 0;
  }

  // Get items untuk hari yang dipilih
  List<TripItem> get _dayItems {
    final targetDate = _trip.startDate.add(Duration(days: _selectedDayIndex));
    return _trip.items
        .where(
          (item) =>
              item.date.year == targetDate.year &&
              item.date.month == targetDate.month &&
              item.date.day == targetDate.day,
        )
        .toList()
      ..sort((a, b) => a.time.compareTo(b.time));
  }

  // Update trip (add item, dll)
  void _updateTrip(Trip updatedTrip) {
    setState(() => _trip = updatedTrip);
    widget.onUpdate(updatedTrip);
  }

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _trip.title,
          style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        centerTitle: false,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: _editTrip,
            tooltip: 'Edit Trip',
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => widget.onDelete(_trip.id),
            tooltip: 'Hapus Trip',
          ),
        ],
      ),

      body: CustomScrollView(
        slivers: [
          // ===== TRIP HEADER =====
          SliverToBoxAdapter(child: _buildTripHeader(responsive)),

          // ===== DAY SELECTOR =====
          SliverToBoxAdapter(child: _buildDaySelector(responsive)),

          // ===== ITINERARY LIST =====
          SliverToBoxAdapter(child: _buildItineraryList(responsive)),

          // ===== BUDGET SUMMARY =====
          SliverToBoxAdapter(
            child: BudgetSummaryCard(
              budgetItems: _trip.budgetItems,
              onAddBudget: _addBudgetItem,
            ),
          ),

          // ===== PACKING LIST SUMMARY =====
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                responsive.pagePadding,
                0,
                responsive.pagePadding,
                16,
              ),
              child: _buildPackingSummary(responsive),
            ),
          ),

          // ===== ACTION BUTTONS =====
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(responsive.pagePadding),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _addItineraryItem,
                      icon: const Icon(Icons.add_outlined),
                      label: const Text('Tambah Aktivitas'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => _navigateToPackingList(),
                      icon: const Icon(Icons.checklist_outlined),
                      label: const Text('Packing List'),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  // ===== TRIP HEADER =====
  Widget _buildTripHeader(Responsive responsive) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final now = DateTime.now();
    final isUpcoming = _trip.startDate.isAfter(now);
    final isOngoing =
        _trip.startDate.isBefore(now) && _trip.endDate.isAfter(now);

    Color statusColor;
    String statusText;
    if (isUpcoming) {
      statusColor = Colors.blue;
      statusText = 'Akan Datang';
    } else if (isOngoing) {
      statusColor = Colors.green;
      statusText = 'Sedang Berjalan';
    } else {
      statusColor = Colors.grey;
      statusText = 'Selesai';
    }

    return Container(
      margin: EdgeInsets.all(responsive.pagePadding),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colorScheme.primaryContainer,
            colorScheme.primaryContainer.withValues(alpha: 0.5),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  statusText,
                  style: textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                '${_trip.totalDays} Hari ${_trip.totalDays - 1} Malam',
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _trip.destination,
            style: textTheme.bodyLarge?.copyWith(
              color: colorScheme.onPrimaryContainer.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildHeaderStat(
                  icon: Icons.event_note_outlined,
                  label: 'Aktivitas',
                  value: '${_trip.items.length}',
                ),
              ),
              Container(
                width: 1,
                height: 40,
                color: colorScheme.onPrimaryContainer.withValues(alpha: 0.2),
              ),
              Expanded(
                child: _buildHeaderStat(
                  icon: Icons.attach_money_outlined,
                  label: 'Total Budget',
                  value: formatRupiah(_trip.totalBudget),
                ),
              ),
              Container(
                width: 1,
                height: 40,
                color: colorScheme.onPrimaryContainer.withValues(alpha: 0.2),
              ),
              Expanded(
                child: _buildHeaderStat(
                  icon: Icons.date_range_outlined,
                  label: 'Periode',
                  value:
                      '${formatDateIndonesia(_trip.startDate)} - ${formatDateIndonesia(_trip.endDate)}',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderStat({
    required IconData icon,
    required String label,
    required String value,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Icon(icon, size: 24, color: colorScheme.onPrimaryContainer),
        const SizedBox(height: 4),
        Text(
          label,
          style: textTheme.labelSmall?.copyWith(
            color: colorScheme.onPrimaryContainer.withValues(alpha: 0.7),
          ),
        ),
        Text(
          value,
          style: textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: colorScheme.onPrimaryContainer,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  // ===== DAY SELECTOR =====
  Widget _buildDaySelector(Responsive responsive) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final cardWidth = responsive.isDesktop ? 100.0 : 80.0;
    final dayFontSize = responsive.fontSize(16);
    final dayNumberSize = responsive.fontSize(24);

    return Container(
      height: cardWidth + 20,
      margin: EdgeInsets.symmetric(horizontal: responsive.pagePadding),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _trip.totalDays,
        itemBuilder: (context, index) {
          final date = _trip.startDate.add(Duration(days: index));
          final isSelected = index == _selectedDayIndex;
          final dayItems = _getItemsForDay(index);

          return GestureDetector(
            onTap: () => setState(() => _selectedDayIndex = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: cardWidth,
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected
                    ? colorScheme.primary
                    : colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected
                      ? colorScheme.primary
                      : colorScheme.outlineVariant,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: colorScheme.primary.withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _getDayName(date.weekday),
                    style: textTheme.labelMedium?.copyWith(
                      fontSize: dayFontSize * 0.75,
                      color: isSelected
                          ? colorScheme.onPrimary
                          : colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date.day.toString(),
                    style: textTheme.titleLarge?.copyWith(
                      fontSize: dayNumberSize,
                      fontWeight: FontWeight.w800,
                      color: isSelected
                          ? colorScheme.onPrimary
                          : colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _getMonthName(date.month),
                    style: textTheme.labelSmall?.copyWith(
                      fontSize: dayFontSize * 0.75,
                      color: isSelected
                          ? colorScheme.onPrimary.withValues(alpha: 0.8)
                          : colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: dayItems.isEmpty
                          ? colorScheme.onSurfaceVariant.withValues(alpha: 0.3)
                          : isSelected
                          ? colorScheme.onPrimary
                          : colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  String _getDayName(int weekday) {
    const days = ['Min', 'Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab'];
    return days[weekday % 7];
  }

  String _getMonthName(int month) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des',
    ];
    return months[month - 1];
  }

  List<TripItem> _getItemsForDay(int dayIndex) {
    final targetDate = _trip.startDate.add(Duration(days: dayIndex));
    return _trip.items
        .where(
          (item) =>
              item.date.year == targetDate.year &&
              item.date.month == targetDate.month &&
              item.date.day == targetDate.day,
        )
        .toList();
  }

  // ===== ITINERARY LIST =====
  Widget _buildItineraryList(Responsive responsive) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final items = _dayItems;
    final targetDate = _trip.startDate.add(Duration(days: _selectedDayIndex));

    if (items.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(responsive.pagePadding),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.5,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.event_busy_outlined,
                    size: responsive.isDesktop ? 64 : 48,
                    color: colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Belum ada aktivitas di hari ini',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tambah itinerary untuk ${formatDateIndonesia(targetDate)}',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: _addItineraryItem,
                    icon: const Icon(Icons.add_outlined),
                    label: const Text('Tambah Aktivitas'),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(
        responsive.pagePadding,
        0,
        responsive.pagePadding,
        16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Itinerary ${formatDayDate(targetDate)}',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          ...items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            return _buildItineraryItem(item, index);
          }),
        ],
      ),
    );
  }

  Widget _buildItineraryItem(TripItem item, int index) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Time & Type indicator
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: item.type.color,
                  shape: BoxShape.circle,
                  border: Border.all(color: colorScheme.surface, width: 2),
                ),
              ),
              if (index < _dayItems.length - 1)
                Container(
                  width: 2,
                  height: 40,
                  color: item.type.color.withValues(alpha: 0.3),
                ),
            ],
          ),
          const SizedBox(width: 16),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // Time
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: item.type.color.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        item.time,
                        style: textTheme.labelSmall?.copyWith(
                          color: item.type.color,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Type badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: item.type.color.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            item.type.icon,
                            size: 12,
                            color: item.type.color,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            item.type.label,
                            style: textTheme.labelSmall?.copyWith(
                              color: item.type.color,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  item.title,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (item.description.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    item.description,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
                if (item.location.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        item.location,
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          // Actions
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'edit') _editItineraryItem(item);
              if (value == 'delete') _deleteItineraryItem(item);
            },
            itemBuilder: (context) => [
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
            icon: Icon(Icons.more_vert, color: colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  // ===== PACKING SUMMARY =====
  Widget _buildPackingSummary(Responsive responsive) {
    // Untuk demo, gunakan dummy packing items
    final items = dummyPackingItems.take(10).toList();
    final total = items.length;
    final checked = items.where((i) => i.isChecked).length;

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final double cardWidth = responsive.isDesktop ? 400.0 : double.infinity;

    return SizedBox(
      width: cardWidth,
      child: Card(
        margin: EdgeInsets.zero,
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
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextButton(
                    onPressed: _navigateToPackingList,
                    child: const Text('Lihat Semua'),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: total > 0 ? checked / total : 0,
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
                backgroundColor: colorScheme.surfaceContainerHighest,
                valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
              ),
              const SizedBox(height: 8),
              Text(
                '$checked dari $total item siap',
                style: textTheme.bodySmall,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: items.take(3).map((item) {
                  final catColor = PackingCategory.getColor(item.category);
                  final catIcon = PackingCategory.getIcon(item.category);
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: item.isChecked
                          ? catColor.withValues(alpha: 0.15)
                          : colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: item.isChecked
                            ? catColor.withValues(alpha: 0.5)
                            : colorScheme.outlineVariant,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          catIcon,
                          size: 16,
                          color: item.isChecked
                              ? catColor
                              : colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          item.name,
                          style: textTheme.bodySmall?.copyWith(
                            decoration: item.isChecked
                                ? TextDecoration.lineThrough
                                : null,
                            color: item.isChecked
                                ? colorScheme.onSurfaceVariant
                                : colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
              if (items.length > 3)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    '+ ${items.length - 3} item lagi...',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  // ===== ACTIONS =====
  void _editTrip() {
    // Bisa implementasi edit trip di sini
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Edit trip dari detail page coming soon')),
    );
  }

  void _addItineraryItem() {
    final targetDate = _trip.startDate.add(Duration(days: _selectedDayIndex));
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _ItineraryFormBottomSheet(
        initialDate: targetDate,
        onSave: (newItem) {
          setState(() {
            _trip = Trip(
              id: _trip.id,
              title: _trip.title,
              destination: _trip.destination,
              startDate: _trip.startDate,
              endDate: _trip.endDate,
              items: [..._trip.items, newItem],
              budgetItems: _trip.budgetItems,
            );
          });
          widget.onUpdate(_trip);
        },
      ),
    );
  }

  void _editItineraryItem(TripItem item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _ItineraryFormBottomSheet(
        initialItem: item,
        initialDate: item.date,
        onSave: (updatedItem) {
          setState(() {
            _trip = Trip(
              id: _trip.id,
              title: _trip.title,
              destination: _trip.destination,
              startDate: _trip.startDate,
              endDate: _trip.endDate,
              items: _trip.items
                  .map((i) => i.id == item.id ? updatedItem : i)
                  .toList(),
              budgetItems: _trip.budgetItems,
            );
          });
          widget.onUpdate(_trip);
        },
      ),
    );
  }

  void _deleteItineraryItem(TripItem item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Aktivitas'),
        content: Text('Hapus "${item.title}" dari itinerary?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              setState(() {
                _trip = Trip(
                  id: _trip.id,
                  title: _trip.title,
                  destination: _trip.destination,
                  startDate: _trip.startDate,
                  endDate: _trip.endDate,
                  items: _trip.items.where((i) => i.id != item.id).toList(),
                  budgetItems: _trip.budgetItems,
                );
              });
              widget.onUpdate(_trip);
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

  void _addBudgetItem() {
    showBudgetFormDialog(
      context,
      onSave: (newItem) {
        setState(() {
          _trip = Trip(
            id: _trip.id,
            title: _trip.title,
            destination: _trip.destination,
            startDate: _trip.startDate,
            endDate: _trip.endDate,
            items: _trip.items,
            budgetItems: [..._trip.budgetItems, newItem],
          );
        });
        widget.onUpdate(_trip);
      },
    );
  }

  void _navigateToPackingList() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            PackingListPage(tripId: _trip.id, tripTitle: _trip.title),
      ),
    );
  }
}

// Bottom Sheet Form untuk Itinerary Item
class _ItineraryFormBottomSheet extends StatefulWidget {
  final TripItem? initialItem;
  final DateTime initialDate;
  final Function(TripItem) onSave;

  const _ItineraryFormBottomSheet({
    this.initialItem,
    required this.initialDate,
    required this.onSave,
  });

  @override
  State<_ItineraryFormBottomSheet> createState() =>
      _ItineraryFormBottomSheetState();
}

class _ItineraryFormBottomSheetState extends State<_ItineraryFormBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _locationController;
  late TextEditingController _timeController;
  late TripItemType _selectedType;
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    final item = widget.initialItem;
    _titleController = TextEditingController(text: item?.title ?? '');
    _descriptionController = TextEditingController(
      text: item?.description ?? '',
    );
    _locationController = TextEditingController(text: item?.location ?? '');
    _timeController = TextEditingController(text: item?.time ?? '08:00');
    _selectedType = item?.type ?? TripItemType.activity;
    _selectedDate = item?.date ?? widget.initialDate;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _timeController.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(
        hour: int.parse(_timeController.text.split(':')[0]),
        minute: int.parse(_timeController.text.split(':')[1]),
      ),
    );
    if (picked != null) {
      setState(() {
        _timeController.text =
            '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
      });
    }
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final item = TripItem(
      id:
          widget.initialItem?.id ??
          'ti_${DateTime.now().millisecondsSinceEpoch}',
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      date: _selectedDate,
      time: _timeController.text,
      location: _locationController.text.trim(),
      type: _selectedType,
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
                  isEdit ? 'Edit Aktivitas' : 'Tambah Aktivitas',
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
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Judul *',
                prefixIcon: Icon(Icons.title_outlined),
                hintText: 'Contoh: Kunjungi Candi Borobudur',
              ),
              validator: (v) =>
                  v?.trim().isEmpty == true ? 'Judul tidak boleh kosong' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Deskripsi',
                prefixIcon: Icon(Icons.description_outlined),
                hintText: 'Detail aktivitas...',
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _locationController,
              decoration: const InputDecoration(
                labelText: 'Lokasi',
                prefixIcon: Icon(Icons.location_on_outlined),
                hintText: 'Contoh: Borobudur, Magelang',
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: _pickTime,
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Waktu *',
                        prefixIcon: Icon(Icons.access_time_outlined),
                      ),
                      child: Text(_timeController.text),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<TripItemType>(
              initialValue: _selectedType,
              decoration: const InputDecoration(
                labelText: 'Tipe *',
                prefixIcon: Icon(Icons.category_outlined),
              ),
              items: TripItemType.values
                  .map(
                    (type) => DropdownMenuItem(
                      value: type,
                      child: Row(
                        children: [
                          Icon(type.icon, size: 18, color: type.color),
                          const SizedBox(width: 8),
                          Text(type.label),
                        ],
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (v) => setState(() => _selectedType = v!),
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
