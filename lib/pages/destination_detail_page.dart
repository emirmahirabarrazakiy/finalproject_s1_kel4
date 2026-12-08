// Destination Detail Page - Halaman detail destinasi wisata
// Menampilkan gambar full, deskripsi, info lengkap, dan aksi (responsive)

import 'package:flutter/material.dart';
import '../../models/destination.dart';
import '../../data/dummy_data.dart';
import '../../widgets/destination_card.dart';
import '../../utils/app_theme.dart';
import '../../utils/responsive.dart';

class DestinationDetailPage extends StatefulWidget {
  final Destination destination;

  const DestinationDetailPage({super.key, required this.destination});

  @override
  State<DestinationDetailPage> createState() => _DestinationDetailPageState();
}

class _DestinationDetailPageState extends State<DestinationDetailPage> {
  bool _isFavorite = false;
  double _userRating = 0;
  bool _showFullDescription = false;

  @override
  Widget build(BuildContext context) {
    final responsive = context.responsive;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final dest = widget.destination;

    return Scaffold(
      // Menggunakan CustomScrollView dengan SliverAppBar untuk efek parallax
      body: CustomScrollView(
        slivers: [
          // ===== SLIVER APP BAR DENGAN GAMBAR =====
          SliverAppBar(
            expandedHeight: responsive.isDesktop ? 350 : 300,
            pinned: true,
            stretch: true,
            backgroundColor: colorScheme.surface,
            leading: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                ),
                onPressed: () => Navigator.pop(context),
              ),
            ),
            actions: [
              // Favorite button
              Container(
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: Icon(
                    _isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: _isFavorite ? Colors.red : Colors.white,
                  ),
                  onPressed: () => setState(() => _isFavorite = !_isFavorite),
                ),
              ),
              // Share button
              Container(
                margin: const EdgeInsets.only(right: 16),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  icon: const Icon(Icons.share_outlined, color: Colors.white),
                  onPressed: _shareDestination,
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground],
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Gambar destinasi
                  Image.network(
                    dest.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: colorScheme.surfaceContainerHighest,
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          size: 80,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      );
                    },
                  ),
                  // Gradient overlay di bawah
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.7),
                        ],
                        stops: const [0.6, 1.0],
                      ),
                    ),
                  ),
                  // Info di bawah gambar
                  Positioned(
                    left: 16,
                    right: 16,
                    bottom: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Rating & Review
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.amber,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.star_rounded,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    dest.rating.toStringAsFixed(1),
                                    style: textTheme.titleMedium?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '(${dest.reviewCount} ulasan)',
                              style: textTheme.bodyMedium?.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            const Spacer(),
                            // Tags
                            Wrap(
                              spacing: 6,
                              children: dest.tags.take(3).map((tag) {
                                return Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    tag,
                                    style: textTheme.labelSmall?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ===== KONTEN DETAIL =====
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(responsive.pagePadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ===== NAMA & LOKASI =====
                  Text(
                    dest.name,
                    style: textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 20,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          dest.location,
                          style: textTheme.bodyLarge?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  // Harga & Jam Buka
                  Row(
                    children: [
                      if (dest.price > 0) ...[
                        Icon(
                          Icons.attach_money_outlined,
                          size: 18,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          formatRupiah(dest.price),
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: colorScheme.primary,
                          ),
                        ),
                        const SizedBox(width: 16),
                      ],
                      Icon(
                        Icons.access_time_outlined,
                        size: 18,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        dest.openHours,
                        style: textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // ===== DESKRIPSI =====
                  _buildSectionTitle('Tentang Destinasi'),
                  const SizedBox(height: 8),
                  AnimatedCrossFade(
                    firstChild: Text(
                      dest.description,
                      style: textTheme.bodyLarge?.copyWith(height: 1.6),
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                    ),
                    secondChild: Text(
                      dest.description,
                      style: textTheme.bodyLarge?.copyWith(height: 1.6),
                    ),
                    crossFadeState: _showFullDescription
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    duration: const Duration(milliseconds: 300),
                  ),
                  if (dest.description.length > 200)
                    TextButton(
                      onPressed: () => setState(
                        () => _showFullDescription = !_showFullDescription,
                      ),
                      child: Text(
                        _showFullDescription
                            ? 'Tampilkan Lebih Sedikit'
                            : 'Baca Selengkapnya',
                      ),
                    ),

                  const SizedBox(height: 24),

                  // ===== INFO PRAKTIS =====
                  _buildSectionTitle('Informasi Praktis'),
                  const SizedBox(height: 12),
                  _buildInfoGrid(responsive),

                  const SizedBox(height: 24),

                  // ===== FASILITAS / TAGS =====
                  _buildSectionTitle('Kategori & Fasilitas'),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: dest.tags.map((tag) {
                      return Chip(
                        label: Text(tag),
                        avatar: Icon(_getTagIcon(tag), size: 16),
                        backgroundColor: colorScheme.secondaryContainer
                            .withValues(alpha: 0.5),
                        labelStyle: textTheme.labelMedium?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 24),

                  // ===== RATING USER =====
                  _buildSectionTitle('Beri Rating'),
                  const SizedBox(height: 12),
                  _buildRatingInput(),

                  const SizedBox(height: 24),

                  // ===== DESTINASI TERKAIT =====
                  _buildSectionTitle('Destinasi Terdekat'),
                  const SizedBox(height: 12),
                  _buildNearbyDestinations(),

                  const SizedBox(height: 100), // Space for bottom button
                ],
              ),
            ),
          ),
        ],
      ),

      // ===== BOTTOM ACTION BAR =====
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(responsive.pagePadding),
        decoration: BoxDecoration(
          color: colorScheme.surface,
          border: Border(top: BorderSide(color: colorScheme.outlineVariant)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SafeArea(
          child: Row(
            children: [
              // Navigasi
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _openMaps,
                  icon: const Icon(Icons.navigation_outlined),
                  label: const Text('Navigasi'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Tambah ke Trip
              Expanded(
                child: FilledButton.icon(
                  onPressed: _addToTrip,
                  icon: const Icon(Icons.add_outlined),
                  label: const Text('Tambah ke Trip'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper: Section title
  Widget _buildSectionTitle(String title) {
    final textTheme = Theme.of(context).textTheme;
    return Text(
      title,
      style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
    );
  }

  // Helper: Info grid (responsive)
  Widget _buildInfoGrid(Responsive responsive) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final dest = widget.destination;

    final infoItems = [
      (
        'Biaya Masuk',
        dest.price > 0 ? formatRupiah(dest.price) : 'Gratis',
        Icons.attach_money_outlined,
      ),
      ('Jam Buka', dest.openHours, Icons.access_time_outlined),
      (
        'Rating',
        '${dest.rating}/5.0 (${dest.reviewCount} review)',
        Icons.star_outlined,
      ),
      (
        'Koordinat',
        '${dest.latitude.toStringAsFixed(4)}, ${dest.longitude.toStringAsFixed(4)}',
        Icons.gps_fixed_outlined,
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: responsive.isDesktop
            ? 4
            : (responsive.isTablet ? 3 : 2),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: responsive.isDesktop ? 2.2 : 2.5,
      ),
      itemCount: infoItems.length,
      itemBuilder: (context, index) {
        final (label, value, icon) = infoItems[index];
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Icon(icon, size: 18, color: colorScheme.primary),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      label,
                      style: textTheme.labelMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        );
      },
    );
  }

  // Helper: Rating input
  Widget _buildRatingInput() {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(5, (index) {
            return IconButton(
              icon: Icon(
                index < _userRating
                    ? Icons.star_rounded
                    : Icons.star_border_rounded,
                color: index < _userRating
                    ? Colors.amber
                    : colorScheme.onSurfaceVariant,
                size: 36,
              ),
              onPressed: () => setState(() => _userRating = index + 1.0),
            );
          }),
        ),
        if (_userRating > 0)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: FilledButton.icon(
              onPressed: _submitRating,
              icon: const Icon(Icons.send_outlined),
              label: const Text('Kirim Rating'),
            ),
          ),
      ],
    );
  }

  // Helper: Nearby destinations (responsive height)
  Widget _buildNearbyDestinations() {
    final responsive = context.responsive;
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    // Filter destinasi lain (bukan yang sama)
    final nearby = dummyDestinations
        .where((d) => d.id != widget.destination.id)
        .take(4)
        .toList();

    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: nearby.length,
        itemBuilder: (context, index) {
          final dest = nearby[index];
          return Container(
            width: responsive.isDesktop ? 200 : 160,
            margin: const EdgeInsets.only(right: 12),
            child: DestinationCard(
              destination: dest,
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DestinationDetailPage(destination: dest),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  // Helper: Get icon for tag
  IconData _getTagIcon(String tag) {
    switch (tag.toLowerCase()) {
      case 'pantai':
        return Icons.beach_access_outlined;
      case 'gunung':
        return Icons.landscape_outlined;
      case 'sejarah':
      case 'budaya':
        return Icons.museum_outlined;
      case 'diving':
      case 'snorkeling':
        return Icons.pool_outlined;
      case 'sunset':
        return Icons.wb_sunny_outlined;
      case 'kuliner':
        return Icons.restaurant_outlined;
      case 'adventure':
        return Icons.hiking_outlined;
      default:
        return Icons.place_outlined;
    }
  }

  // Actions
  void _shareDestination() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Bagikan ${widget.destination.name} ke teman...')),
    );
  }

  void _openMaps() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Membuka Google Maps...')));
  }

  void _addToTrip() {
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
                'Tambah ke Trip',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.add_circle_outline),
                title: const Text('Buat Trip Baru'),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Fitur buat trip baru coming soon!'),
                    ),
                  );
                },
              ),
              ...dummyTrips.take(3).map((trip) {
                return ListTile(
                  leading: const Icon(Icons.event_outlined),
                  title: Text(trip.title),
                  subtitle: Text(trip.destination),
                  onTap: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Ditambahkan ke "${trip.title}"')),
                    );
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  void _submitRating() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Rating $_userRating bintang dikirim! Terima kasih.'),
      ),
    );
  }
}
