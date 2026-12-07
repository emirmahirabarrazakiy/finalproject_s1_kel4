// Home Page - Halaman utama menampilkan daftar destinasi wisata
// Menggunakan GridView responsif untuk tampilan kartu destinasi

import 'package:flutter/material.dart';
import '../../models/destination.dart';
import '../../data/dummy_data.dart';
import '../../widgets/destination_card.dart';
import '../../utils/app_theme.dart';
import '../../utils/responsive.dart';
import 'destination_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // State untuk filter dan pencarian
  String _searchQuery = '';
  String _selectedTag = 'Semua';
  final List<String> _allTags = [
    'Semua',
    'Pantai',
    'Gunung',
    'Sejarah',
    'Budaya',
    'Diving',
    'Snorkeling',
    'Sunset',
    'Kuliner',
    'Adventure',
  ];

  // Controller untuk search field
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Filter destinasi berdasarkan search query dan tag
  List<Destination> get _filteredDestinations {
    return dummyDestinations.where((dest) {
      final matchesSearch = dest.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          dest.location.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          dest.description.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesTag = _selectedTag == 'Semua' || dest.tags.contains(_selectedTag);
      return matchesSearch && matchesTag;
    }).toList();
  }

  // Navigasi ke halaman detail
  void _navigateToDetail(Destination destination) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DestinationDetailPage(destination: destination),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      // AppBar dengan search
      appBar: AppBar(
        title: Text(
          'JalanDulu',
          style: textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w800,
            color: colorScheme.onSurface,
          ),
        ),
        centerTitle: false,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        actions: [
          // Filter button
          IconButton(
            icon: const Icon(Icons.filter_list_outlined),
            onPressed: _showFilterBottomSheet,
            tooltip: 'Filter',
          ),
          // Notification bell
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Belum ada notifikasi baru')),
              );
            },
            tooltip: 'Notifikasi',
          ),
        ],
      ),

      // Body dengan search bar dan grid destinasi
      body: Column(
        children: [
          // ===== SEARCH BAR =====
          Padding(
            padding: EdgeInsets.fromLTRB(
              responsive.pagePadding,
              8,
              responsive.pagePadding,
              12,
            ),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Cari destinasi...',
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
                fillColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              onChanged: (value) => setState(() => _searchQuery = value),
              textInputAction: TextInputAction.search,
            ),
          ),

          // ===== TAG FILTER CHIPS =====
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: responsive.pagePadding),
              itemCount: _allTags.length,
              itemBuilder: (context, index) {
                final tag = _allTags[index];
                final isSelected = tag == _selectedTag;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(tag),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() => _selectedTag = tag);
                    },
                    selectedColor: colorScheme.primaryContainer,
                    labelStyle: textTheme.labelMedium?.copyWith(
                      color: isSelected
                          ? colorScheme.onPrimaryContainer
                          : colorScheme.onSurfaceVariant,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(
                        color: isSelected
                            ? colorScheme.primary
                            : colorScheme.outlineVariant,
                      ),
                    ),
                    backgroundColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                    showCheckmark: false,
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 8),

          // ===== DESTINATION GRID (Responsive) =====
          Expanded(
            child: _filteredDestinations.isEmpty
                ? _buildEmptyState(responsive)
                : RefreshIndicator(
                    onRefresh: () async {
                      // Simulasi refresh
                      await Future.delayed(const Duration(seconds: 1));
                      setState(() {});
                    },
                    child: GridView.builder(
                      padding: EdgeInsets.all(responsive.pagePadding),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: responsive.gridCrossAxisCount,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: responsive.cardAspectRatio,
                      ),
                      itemCount: _filteredDestinations.length,
                      itemBuilder: (context, index) {
                        final destination = _filteredDestinations[index];
                        return DestinationCard(
                          destination: destination,
                          onTap: () => _navigateToDetail(destination),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),

      // Floating Action Button untuk tambah destinasi (demo)
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Fitur tambah destinasi coming soon!')),
          );
        },
        icon: const Icon(Icons.add_outlined),
        label: const Text('Tambah'),
        tooltip: 'Tambah destinasi baru',
      ),
    );
  }

  // Empty state ketika tidak ada hasil filter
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
              Icons.search_off_outlined,
              size: responsive.isDesktop ? 100 : 80,
              color: colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 16),
            Text(
              'Destinasi tidak ditemukan',
              style: textTheme.headlineSmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _searchQuery.isNotEmpty
                  ? 'Coba kata kunci lain atau hapus filter'
                  : 'Belum ada destinasi dengan tag "$_selectedTag"',
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () {
                _searchController.clear();
                setState(() {
                  _searchQuery = '';
                  _selectedTag = 'Semua';
                });
              },
              icon: const Icon(Icons.refresh_outlined),
              label: const Text('Reset Filter'),
            ),
          ],
        ),
      ),
    );
  }

  // Bottom sheet untuk filter lanjutan
  void _showFilterBottomSheet() {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            padding: EdgeInsets.all(context.responsive.pagePadding),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Filter Destinasi',
                      style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_outlined),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'Harga',
                  style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'all', label: Text('Semua')),
                    ButtonSegment(value: 'free', label: Text('Gratis')),
                    ButtonSegment(value: 'paid', label: Text('Berbayar')),
                  ],
                  selected: {'all'},
                  onSelectionChanged: (selection) {
                    // TODO: Implement price filter
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  'Rating Minimum',
                  style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Slider(
                  value: 0,
                  min: 0,
                  max: 5,
                  divisions: 10,
                  label: '0.0',
                  onChanged: (value) {
                    // TODO: Implement rating filter
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text('Reset'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text('Terapkan'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}