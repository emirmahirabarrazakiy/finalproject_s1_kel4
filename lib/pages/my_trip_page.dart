// My Trip Page - Halaman daftar perjalanan (itinerary & budget)
// Menampilkan daftar trip dengan status, dan detail saat diklik (responsive)

import 'package:flutter/material.dart';
import '../../models/trip.dart';
import '../../data/dummy_data.dart';
import '../../widgets/trip_card.dart';
import '../../utils/app_theme.dart';
import '../../utils/responsive.dart';
import 'trip_detail_page.dart';

class MyTripPage extends StatefulWidget {
  const MyTripPage({super.key});

  @override
  State<MyTripPage> createState() => _MyTripPageState();
}

class _MyTripPageState extends State<MyTripPage> {
  // State untuk daftar trip (mutable untuk demo add/edit/delete)
  late List<Trip> _trips;

  @override
  void initState() {
    super.initState();
    _trips = List.from(dummyTrips);
  }

  // Navigasi ke detail trip
  void _navigateToDetail(Trip trip) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TripDetailPage(
          trip: trip,
          onUpdate: _updateTrip,
          onDelete: _deleteTrip,
        ),
      ),
    ).then((_) {
      // Refresh saat kembali dari detail
      setState(() {});
    });
  }

  // Tambah trip baru
  void _addNewTrip() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _TripFormBottomSheet(
        onSave: (trip) {
          setState(() => _trips.insert(0, trip));
        },
      ),
    );
  }

  // Update trip
  void _updateTrip(Trip updatedTrip) {
    setState(() {
      final index = _trips.indexWhere((t) => t.id == updatedTrip.id);
      if (index != -1) _trips[index] = updatedTrip;
    });
  }

  // Hapus trip
  void _deleteTrip(String tripId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Trip'),
        content: const Text(
          'Apakah Anda yakin ingin menghapus trip ini? Tindakan ini tidak dapat dibatalkan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () {
              setState(() => _trips.removeWhere((t) => t.id == tripId));
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Trip dihapus')));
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

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Perjalananku',
          style: textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
            color: colorScheme.onSurface,
          ),
        ),
        centerTitle: false,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list_outlined),
            onPressed: _showFilterOptions,
            tooltip: 'Filter',
          ),
        ],
      ),

      body: _trips.isEmpty
          ? _buildEmptyState(responsive)
          : RefreshIndicator(
              onRefresh: () async {
                await Future.delayed(const Duration(milliseconds: 500));
                setState(() {});
              },
              child: ListView.builder(
                padding: EdgeInsets.all(responsive.pagePadding),
                itemCount: _trips.length,
                itemBuilder: (context, index) {
                  final trip = _trips[index];
                  return TripCard(
                    trip: trip,
                    onTap: () => _navigateToDetail(trip),
                    onEdit: () => _editTrip(trip),
                    onDelete: () => _deleteTrip(trip.id),
                  );
                },
              ),
            ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addNewTrip,
        icon: const Icon(Icons.add_outlined),
        label: const Text('Trip Baru'),
        tooltip: 'Buat perjalanan baru',
      ),
    );
  }

  // Empty state
  Widget _buildEmptyState(Responsive responsive) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(responsive.pagePadding),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(responsive.isDesktop ? 32 : 24),
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer.withValues(alpha: 0.3),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.luggage_outlined,
                size: responsive.isDesktop ? 80 : 64,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Belum Ada Perjalanan',
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Mulai rencanakan liburan impianmu\ndengan membuat trip pertama!',
              style: textTheme.bodyLarge?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            FilledButton.icon(
              onPressed: _addNewTrip,
              icon: const Icon(Icons.add_outlined),
              label: const Text('Buat Trip Pertama'),
              style: FilledButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Filter options
  void _showFilterOptions() {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Filter Trip',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              ...[
                ('Semua', 'all'),
                ('Akan Datang', 'upcoming'),
                ('Sedang Berjalan', 'ongoing'),
                ('Selesai', 'past'),
              ].map((item) {
                return ListTile(
                  title: Text(item.$1),
                  leading: Radio<String>(
                    value: item.$2,
                    groupValue: 'all',
                    onChanged: (value) {},
                  ),
                  onTap: () => Navigator.pop(context),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  // Edit trip - buka form dengan data existing
  void _editTrip(Trip trip) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _TripFormBottomSheet(
        initialTrip: trip,
        onSave: (updatedTrip) => _updateTrip(updatedTrip),
      ),
    );
  }
}

// Bottom Sheet Form untuk buat/edit trip
class _TripFormBottomSheet extends StatefulWidget {
  final Trip? initialTrip;
  final Function(Trip) onSave;

  const _TripFormBottomSheet({this.initialTrip, required this.onSave});

  @override
  State<_TripFormBottomSheet> createState() => _TripFormBottomSheetState();
}

class _TripFormBottomSheetState extends State<_TripFormBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _destinationController;
  late DateTime _startDate;
  late DateTime _endDate;

  @override
  void initState() {
    super.initState();
    final trip = widget.initialTrip;
    _titleController = TextEditingController(text: trip?.title ?? '');
    _destinationController = TextEditingController(
      text: trip?.destination ?? '',
    );
    _startDate = trip?.startDate ?? DateTime.now().add(const Duration(days: 7));
    _endDate = trip?.endDate ?? DateTime.now().add(const Duration(days: 10));
  }

  @override
  void dispose() {
    _titleController.dispose();
    _destinationController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(bool isStart) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isStart ? _startDate : _endDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startDate = picked;
          // Pastikan end date tidak sebelum start date
          if (_endDate.isBefore(_startDate)) {
            _endDate = _startDate.add(const Duration(days: 1));
          }
        } else {
          _endDate = picked;
        }
      });
    }
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final trip = Trip(
      id:
          widget.initialTrip?.id ??
          'trip_${DateTime.now().millisecondsSinceEpoch}',
      title: _titleController.text.trim(),
      destination: _destinationController.text.trim(),
      startDate: _startDate,
      endDate: _endDate,
      items: widget.initialTrip?.items ?? [],
      budgetItems: widget.initialTrip?.budgetItems ?? [],
    );

    widget.onSave(trip);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isEdit = widget.initialTrip != null;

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
                  isEdit ? 'Edit Trip' : 'Trip Baru',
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

            // Judul Trip
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Judul Trip *',
                hintText: 'Contoh: Liburan Bali 4 Hari 3 Malam',
                prefixIcon: Icon(Icons.title_outlined),
              ),
              validator: (v) =>
                  v?.trim().isEmpty == true ? 'Judul tidak boleh kosong' : null,
            ),
            const SizedBox(height: 16),

            // Destinasi
            TextFormField(
              controller: _destinationController,
              decoration: const InputDecoration(
                labelText: 'Destinasi *',
                hintText: 'Contoh: Bali, Indonesia',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
              validator: (v) => v?.trim().isEmpty == true
                  ? 'Destinasi tidak boleh kosong'
                  : null,
            ),
            const SizedBox(height: 16),

            // Tanggal Mulai & Selesai
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => _pickDate(true),
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Tanggal Mulai *',
                        prefixIcon: Icon(Icons.calendar_today_outlined),
                      ),
                      child: Text(formatDateIndonesia(_startDate)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: InkWell(
                    onTap: () => _pickDate(false),
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Tanggal Selesai *',
                        prefixIcon: Icon(Icons.event_outlined),
                      ),
                      child: Text(formatDateIndonesia(_endDate)),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Actions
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
                    child: Text(isEdit ? 'Simpan Perubahan' : 'Buat Trip'),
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
