// Data dummy untuk aplikasi JalanDulu
// Semua data disimpan lokal tanpa backend/API

import '../models/destination.dart';
import '../models/trip.dart';
import '../models/packing_item.dart';
import '../models/budget_item.dart';

// ============================================
// DUMMY DESTINATIONS
// ============================================
final List<Destination> dummyDestinations = [
  Destination(
    id: 'dest_1',
    name: 'Pantai Kuta',
    location: 'Bali, Indonesia',
    description:
        'Pantai Kuta adalah salah satu pantai paling terkenal di Bali dengan pemandangan matahari terbenam yang spektakuler. Pasir putihnya yang halus dan ombak yang cocok untuk berselancar membuatnya favorit wisatawan lokal dan mancanegara. Di sekitar pantai terdapat banyak restoran, bar, dan toko suvenir.',
    imageUrl: 'https://images.unsplash.com/photo-1537996194471-e657df975ab4?w=800',
    rating: 4.5,
    reviewCount: 12450,
    tags: ['Pantai', 'Surfing', 'Sunset', 'Hidup Malam'],
    price: 0,
    openHours: '24 Jam',
    latitude: -8.7185,
    longitude: 115.1686,
  ),
  Destination(
    id: 'dest_2',
    name: 'Candi Borobudur',
    location: 'Magelang, Jawa Tengah',
    description:
        'Candi Borobudur adalah candi Buddha terbesar di dunia dan situs warisan dunia UNESCO. Dibangun pada abad ke-9, candi ini memiliki 2.672 panel relief dan 504 patung Buddha. Sunrise di Borobudur adalah pengalaman spiritual yang tak terlupakan dengan pemandangan gunung Merapi dan Merbabu di latar belakang.',
    imageUrl: 'https://images.unsplash.com/photo-1595883390228-a5d5b2b9c5e5?w=800',
    rating: 4.8,
    reviewCount: 8920,
    tags: ['Sejarah', 'Budaya', 'UNESCO', 'Spiritual'],
    price: 50000,
    openHours: '06:00 - 17:00',
    latitude: -7.6079,
    longitude: 110.2038,
  ),
  Destination(
    id: 'dest_3',
    name: 'Gunung Bromo',
    location: 'Probolinggo, Jawa Timur',
    description:
        'Gunung Bromo adalah gunung berapi aktif yang terkenal dengan keindahan matahari terbitnya. Kaldera Tengger dengan lautan pasirnya menciptakan pemandangan seperti di planet lain. Wisatawan biasanya naik ke Penanjakan untuk menonton sunrise, lalu turun ke kawah Bromo.',
    imageUrl: 'https://images.unsplash.com/photo-1598148840245-5b9d0fdc6b3a?w=800',
    rating: 4.7,
    reviewCount: 6540,
    tags: ['Gunung', 'Sunrise', 'Adventure', 'Fotografi'],
    price: 220000,
    openHours: '03:00 - 17:00',
    latitude: -7.9425,
    longitude: 112.9531,
  ),
  Destination(
    id: 'dest_4',
    name: 'Raja Ampat',
    location: 'Papua Barat, Indonesia',
    description:
        'Raja Ampat adalah surga bawah laut dengan keanekaragaman hayati laut paling kaya di dunia. Terdiri dari 1.500 pulau kecil dengan karang hidup, ikan tropis, dan air jernih biru toska. Cocok untuk snorkeling, diving, dan island hopping.',
    imageUrl: 'https://images.unsplash.com/photo-1544551763-46a013bb70d5?w=800',
    rating: 4.9,
    reviewCount: 3210,
    tags: ['Pulau', 'Diving', 'Snorkeling', 'Bahari'],
    price: 1000000,
    openHours: '24 Jam',
    latitude: -0.8567,
    longitude: 130.5556,
  ),
  Destination(
    id: 'dest_5',
    name: 'Taman Nasional Komodo',
    location: 'Nusa Tenggara Timur, Indonesia',
    description:
        'Taman Nasional Komodo adalah habitat asli komodo, kadal terbesar di dunia. Selain komodo, taman ini memiliki pantai pasir merah (Pink Beach), bukit dengan view spektakuler, dan spot snorkeling world-class di Pulau Padar dan Manta Point.',
    imageUrl: 'https://images.unsplash.com/photo-1559827260-dc66d52bef19?w=800',
    rating: 4.6,
    reviewCount: 4320,
    tags: ['Satwa', 'Pantai', 'Hiking', 'Snorkeling'],
    price: 150000,
    openHours: '06:00 - 17:00',
    latitude: -8.5433,
    longitude: 119.4894,
  ),
  Destination(
    id: 'dest_6',
    name: 'Danau Toba',
    location: 'Sumatera Utara, Indonesia',
    description:
        'Danau Toba adalah danau kawah vulkanik terbesar di dunia dengan pulau Samosir di tengahnya. Wisatawan bisa menikmati budaya Batak, rumah adat Bolon, dan pemandangan danau yang menenangkan. Cocok untuk liburan santai dan budaya.',
    imageUrl: 'https://images.unsplash.com/photo-1582560690532-0c37c6d13e6e?w=800',
    rating: 4.4,
    reviewCount: 3890,
    tags: ['Danau', 'Budaya', 'Relaksasi', 'Kuliner'],
    price: 0,
    openHours: '24 Jam',
    latitude: 2.6889,
    longitude: 98.8133,
  ),
  Destination(
    id: 'dest_7',
    name: 'Labuan Bajo',
    location: 'Flores, Nusa Tenggara Timur',
    description:
        'Labuan Bajo adalah gerbang menuju Taman Nasional Komodo. Kota kecil ini kini berkembang pesat dengan hotel berbintang, restoran seafood, dan marina modern. Sunset di Bukit Cinta atau Amelia Sea View adalah magnet wisatawan.',
    imageUrl: 'https://images.unsplash.com/photo-1573843981267-be1999ff37cd?w=800',
    rating: 4.5,
    reviewCount: 5670,
    tags: ['Pantai', 'Sunset', 'Seafood', 'Gerbang Komodo'],
    price: 0,
    openHours: '24 Jam',
    latitude: -8.4882,
    longitude: 119.8867,
  ),
  Destination(
    id: 'dest_8',
    name: 'Yogyakarta',
    location: 'DI Yogyakarta, Jawa Tengah',
    description:
        'Yogyakarta adalah kota budaya dengan keraton, Malioboro, dan dekat dengan Candi Prambanan. Kota pelajar ini menawarkan kuliner khas (gudeg, bakpia), batik, seni tradisional, dan akses mudah ke gunung Merapi dan pantai Selatan.',
    imageUrl: 'https://images.unsplash.com/photo-1595883390228-a5d5b2b9c5e5?w=800',
    rating: 4.6,
    reviewCount: 9870,
    tags: ['Budaya', 'Kuliner', 'Sejarah', 'Belanja'],
    price: 0,
    openHours: '24 Jam',
    latitude: -7.7956,
    longitude: 110.3695,
  ),
];

// ============================================
// DUMMY TRIPS (Itinerary)
// ============================================
final List<Trip> dummyTrips = [
  Trip(
    id: 'trip_1',
    title: 'Liburan Bali 4 Hari 3 Malam',
    destination: 'Bali, Indonesia',
    startDate: DateTime(2025, 7, 15),
    endDate: DateTime(2025, 7, 18),
    items: [
      // Hari 1
      TripItem(
        id: 'ti_1_1',
        title: 'Tiba di Bandara Ngurah Rai',
        description: 'Check-in hotel, istirahat sejenak',
        date: DateTime(2025, 7, 15),
        time: '10:00',
        location: 'Bandara Ngurah Rai, Denpasar',
        type: TripItemType.transport,
      ),
      TripItem(
        id: 'ti_1_2',
        title: 'Makan Siang di Warung Mak Beng',
        description: 'Ikan goreng & sup ikan khas Sanur',
        date: DateTime(2025, 7, 15),
        time: '12:30',
        location: 'Sanur, Denpasar',
        type: TripItemType.meal,
      ),
      TripItem(
        id: 'ti_1_3',
        title: 'Pantai Kuta - Sunset',
        description: 'Santai di pantai, minum kelapa muda',
        date: DateTime(2025, 7, 15),
        time: '16:00',
        location: 'Pantai Kuta, Badung',
        destinationId: 'dest_1',
        type: TripItemType.activity,
      ),
      TripItem(
        id: 'ti_1_4',
        title: 'Makan Malam di Jimbaran',
        description: 'Seafood bakar di tepi pantai',
        date: DateTime(2025, 7, 15),
        time: '19:00',
        location: 'Jimbaran Bay',
        type: TripItemType.meal,
      ),
      // Hari 2
      TripItem(
        id: 'ti_2_1',
        title: 'Uluwatu Temple',
        description: 'Kunjungi pura di tepi karang, lihat tari Kecak',
        date: DateTime(2025, 7, 16),
        time: '09:00',
        location: 'Uluwatu, Badung',
        type: TripItemType.activity,
      ),
      TripItem(
        id: 'ti_2_2',
        title: 'Makan Siang di Warung Nia',
        description: 'Bebek betutu khas Gilimanuk',
        date: DateTime(2025, 7, 16),
        time: '12:00',
        location: 'Ubud, Gianyar',
        type: TripItemType.meal,
      ),
      TripItem(
        id: 'ti_2_3',
        title: 'Tegalalang Rice Terrace',
        description: 'Foto di terasering, kopi luwak',
        date: DateTime(2025, 7, 16),
        time: '14:30',
        location: 'Tegalalang, Ubud',
        type: TripItemType.activity,
      ),
      TripItem(
        id: 'ti_2_4',
        title: 'Kembali ke Hotel - Istirahat',
        description: 'Istirahat di hotel',
        date: DateTime(2025, 7, 16),
        time: '18:00',
        location: 'Hotel, Kuta',
        type: TripItemType.rest,
      ),
      // Hari 3
      TripItem(
        id: 'ti_3_1',
        title: 'Nusa Penida Day Trip',
        description: 'Kelingking Beach, Broken Beach, Angel\'s Billabong',
        date: DateTime(2025, 7, 17),
        time: '06:00',
        location: 'Nusa Penida, Klungkung',
        type: TripItemType.activity,
      ),
      TripItem(
        id: 'ti_3_2',
        title: 'Makan Siang di Nusa Penida',
        description: 'Makan siang di Toyapakeh',
        date: DateTime(2025, 7, 17),
        time: '12:30',
        location: 'Toyapakeh, Nusa Penida',
        type: TripItemType.meal,
      ),
      TripItem(
        id: 'ti_3_3',
        title: 'Kembali ke Bali - Makan Malam',
        description: 'Makan malam di Seminyak',
        date: DateTime(2025, 7, 17),
        time: '18:00',
        location: 'Seminyak, Badung',
        type: TripItemType.meal,
      ),
      // Hari 4
      TripItem(
        id: 'ti_4_1',
        title: 'Belanja Suvenir di Krisna Oleh-oleh',
        description: 'Belanja oleh-oleh khas Bali',
        date: DateTime(2025, 7, 18),
        time: '09:00',
        location: 'Denpasar',
        type: TripItemType.activity,
      ),
      TripItem(
        id: 'ti_4_2',
        title: 'Check-out & Ke Bandara',
        description: 'Check-out hotel dan ke bandara',
        date: DateTime(2025, 7, 18),
        time: '12:00',
        location: 'Bandara Ngurah Rai',
        type: TripItemType.transport,
      ),
    ],
    budgetItems: [
      BudgetItem(
        id: 'bi_1',
        name: 'Tiket Pesawat PP',
        category: BudgetCategory.transport,
        amount: 2500000,
        date: DateTime(2025, 7, 15),
        notes: 'Jakarta - Denpasar PP',
      ),
      BudgetItem(
        id: 'bi_2',
        name: 'Hotel 3 Malam',
        category: BudgetCategory.accommodation,
        amount: 1800000,
        date: DateTime(2025, 7, 15),
        notes: 'Hotel 4 bintang, termasuk sarapan',
      ),
      BudgetItem(
        id: 'bi_3',
        name: 'Transport Lokal (Grab/GoJek)',
        category: BudgetCategory.transport,
        amount: 600000,
        date: DateTime(2025, 7, 15),
      ),
      BudgetItem(
        id: 'bi_4',
        name: 'Makanan & Minuman',
        category: BudgetCategory.food,
        amount: 1200000,
        date: DateTime(2025, 7, 15),
      ),
      BudgetItem(
        id: 'bi_5',
        name: 'Tiket Masuk Wisata',
        category: BudgetCategory.activity,
        amount: 450000,
        date: DateTime(2025, 7, 15),
        notes: 'Uluwatu, Tegalalang, Nusa Penida',
      ),
      BudgetItem(
        id: 'bi_6',
        name: 'Belanja Suvenir',
        category: BudgetCategory.shopping,
        amount: 500000,
        date: DateTime(2025, 7, 18),
      ),
      BudgetItem(
        id: 'bi_7',
        name: 'Asuransi Perjalanan',
        category: BudgetCategory.other,
        amount: 150000,
        date: DateTime(2025, 7, 15),
      ),
    ],
  ),
  Trip(
    id: 'trip_2',
    title: 'Jelajah Yogyakarta 3 Hari',
    destination: 'Yogyakarta, Jawa Tengah',
    startDate: DateTime(2025, 8, 10),
    endDate: DateTime(2025, 8, 12),
    items: [
      TripItem(
        id: 'ti2_1',
        title: 'Tiba di Yogyakarta - Keraton',
        description: 'Kunjungi Keraton Yogyakarta, museum, dan taman',
        date: DateTime(2025, 8, 10),
        time: '09:00',
        location: 'Keraton Yogyakarta',
        type: TripItemType.activity,
      ),
      TripItem(
        id: 'ti2_2',
        title: 'Malioboro - Makan & Belanja',
        description: 'Makan gudeg, belanja bakpia dan batik',
        date: DateTime(2025, 8, 10),
        time: '12:00',
        location: 'Jl. Malioboro',
        type: TripItemType.meal,
      ),
      TripItem(
        id: 'ti2_3',
        title: 'Candi Prambanan - Sunset',
        description: 'Sunset di kompleks Candi Prambanan',
        date: DateTime(2025, 8, 10),
        time: '16:00',
        location: 'Prambanan, Sleman',
        type: TripItemType.activity,
      ),
      TripItem(
        id: 'ti2_4',
        title: 'Borobudur Sunrise',
        description: 'Sunrise di Candi Borobudur, naik ke stupa tertinggi',
        date: DateTime(2025, 8, 11),
        time: '04:30',
        location: 'Borobudur, Magelang',
        type: TripItemType.activity,
      ),
      TripItem(
        id: 'ti2_5',
        title: 'Heha Sky View - Makan Siang',
        description: 'Makan siang dengan view pemandangan pegunungan',
        date: DateTime(2025, 8, 11),
        time: '12:00',
        location: 'Dlingo, Bantul',
        type: TripItemType.meal,
      ),
      TripItem(
        id: 'ti2_6',
        title: 'Pantai Parangtritis',
        description: 'Berkuda, ATV, atau santai di pantai pasir hitam',
        date: DateTime(2025, 8, 11),
        time: '15:00',
        location: 'Parangtritis, Bantul',
        type: TripItemType.activity,
      ),
      TripItem(
        id: 'ti2_7',
        title: 'Pulang ke Kota Asal',
        description: 'Check-out hotel, ke stasiun/bandara untuk pulang',
        date: DateTime(2025, 8, 12),
        time: '10:00',
        location: 'Stasiun Tugu / Bandara Adisutjipto',
        type: TripItemType.transport,
      ),
    ],
    budgetItems: [
      BudgetItem(
        id: 'bi2_1',
        name: 'Tiket Kereta PP',
        category: BudgetCategory.transport,
        amount: 800000,
        date: DateTime(2025, 8, 10),
        notes: 'Jakarta - Yogyakarta PP Eksekutif',
      ),
      BudgetItem(
        id: 'bi2_2',
        name: 'Hotel 2 Malam',
        category: BudgetCategory.accommodation,
        amount: 600000,
        date: DateTime(2025, 8, 10),
        notes: 'Hotel dekat Malioboro',
      ),
      BudgetItem(
        id: 'bi2_3',
        name: 'Transport Lokal',
        category: BudgetCategory.transport,
        amount: 300000,
        date: DateTime(2025, 8, 10),
      ),
      BudgetItem(
        id: 'bi2_4',
        name: 'Makanan',
        category: BudgetCategory.food,
        amount: 500000,
        date: DateTime(2025, 8, 10),
      ),
      BudgetItem(
        id: 'bi2_5',
        name: 'Tiket Masuk Wisata',
        category: BudgetCategory.activity,
        amount: 200000,
        date: DateTime(2025, 8, 10),
        notes: 'Keraton, Borobudur, Prambanan',
      ),
      BudgetItem(
        id: 'bi2_6',
        name: 'Belanja Batik & Bakpia',
        category: BudgetCategory.shopping,
        amount: 400000,
        date: DateTime(2025, 8, 11),
      ),
    ],
  ),
];

// ============================================
// DUMMY PACKING ITEMS
// ============================================
final List<PackingItem> dummyPackingItems = [
  // Pakaian
  PackingItem(id: 'pi_1', name: 'Kaos / T-shirt', category: 'Pakaian', quantity: 5, notes: 'Pilih bahan quick-dry'),
  PackingItem(id: 'pi_2', name: 'Celana pendek / Rok', category: 'Pakaian', quantity: 3),
  PackingItem(id: 'pi_3', name: 'Celana panjang', category: 'Pakaian', quantity: 2, notes: 'Untuk hiking / malam dingin'),
  PackingItem(id: 'pi_4', name: 'Jaket hoodie / Windbreaker', category: 'Pakaian', quantity: 1),
  PackingItem(id: 'pi_5', name: 'Pakaian dalam', category: 'Pakaian', quantity: 7),
  PackingItem(id: 'pi_6', name: 'Kaos kaki', category: 'Pakaian', quantity: 7),
  PackingItem(id: 'pi_7', name: 'Baju tidur', category: 'Pakaian', quantity: 2),
  PackingItem(id: 'pi_8', name: 'Swimwear / Baju renang', category: 'Pakaian', quantity: 2, notes: 'Untuk pantai/kolam renang'),

  // Perlengkapan Mandi
  PackingItem(id: 'pi_9', name: 'Sabun & Shampoo (travel size)', category: 'Perlengkapan Mandi', quantity: 1),
  PackingItem(id: 'pi_10', name: 'Sikat gigi & Pasta gigi', category: 'Perlengkapan Mandi', quantity: 1),
  PackingItem(id: 'pi_11', name: 'Handuk travel / Quick dry towel', category: 'Perlengkapan Mandi', quantity: 1),
  PackingItem(id: 'pi_12', name: 'Deodorant', category: 'Perlengkapan Mandi', quantity: 1),
  PackingItem(id: 'pi_13', name: 'Skincare (toner, moisturizer, sunscreen)', category: 'Perlengkapan Mandi', quantity: 1),
  PackingItem(id: 'pi_14', name: 'Sisir / Hairbrush', category: 'Perlengkapan Mandi', quantity: 1),

  // Elektronik
  PackingItem(id: 'pi_15', name: 'Smartphone & Charger', category: 'Elektronik', quantity: 1),
  PackingItem(id: 'pi_16', name: 'Powerbank', category: 'Elektronik', quantity: 1, notes: 'Min 10000 mAh'),
  PackingItem(id: 'pi_17', name: 'Kamera / GoPro', category: 'Elektronik', quantity: 1),
  PackingItem(id: 'pi_18', name: 'Earphone / Headphone', category: 'Elektronik', quantity: 1),
  PackingItem(id: 'pi_19', name: 'Adapter universal', category: 'Elektronik', quantity: 1),

  // Dokumen & Uang
  PackingItem(id: 'pi_20', name: 'KTP / SIM / Paspor', category: 'Dokumen & Uang', quantity: 1),
  PackingItem(id: 'pi_21', name: 'Tiket Pesawat / Kereta (digital & cetak)', category: 'Dokumen & Uang', quantity: 1),
  PackingItem(id: 'pi_22', name: 'Booking Hotel (konfirmasi)', category: 'Dokumen & Uang', quantity: 1),
  PackingItem(id: 'pi_23', name: 'Uang tunai', category: 'Dokumen & Uang', quantity: 1, notes: 'Untuk tempat yang tidak terima kartu'),
  PackingItem(id: 'pi_24', name: 'Kartu ATM / Kredit', category: 'Dokumen & Uang', quantity: 2),
  PackingItem(id: 'pi_25', name: 'Asuransi perjalanan (polis)', category: 'Dokumen & Uang', quantity: 1),

  // Obat & Kesehatan
  PackingItem(id: 'pi_26', name: 'Obat pribadi (jika ada)', category: 'Obat & Kesehatan', quantity: 1),
  PackingItem(id: 'pi_27', name: 'Plester & Antiseptik', category: 'Obat & Kesehatan', quantity: 1),
  PackingItem(id: 'pi_28', name: 'Obat sakit kepala / perut', category: 'Obat & Kesehatan', quantity: 1),
  PackingItem(id: 'pi_29', name: 'Repellent nyamuk', category: 'Obat & Kesehatan', quantity: 1),
  PackingItem(id: 'pi_30', name: 'Vitamin / Suplemen', category: 'Obat & Kesehatan', quantity: 1),
  PackingItem(id: 'pi_31', name: 'Masker & Handsanitizer', category: 'Obat & Kesehatan', quantity: 5),

  // Makanan & Minuman
  PackingItem(id: 'pi_32', name: 'Botol air minum reusable', category: 'Makanan & Minuman', quantity: 1),
  PackingItem(id: 'pi_33', name: 'Snack / Makanan ringan', category: 'Makanan & Minuman', quantity: 3, notes: 'Untuk perjalanan panjang'),
  PackingItem(id: 'pi_34', name: 'Kopi / Teh sachet', category: 'Makanan & Minuman', quantity: 5),

  // Aksesoris
  PackingItem(id: 'pi_35', name: 'Topi / Cap', category: 'Aksesoris', quantity: 1),
  PackingItem(id: 'pi_36', name: 'Kacamata hitam', category: 'Aksesoris', quantity: 1),
  PackingItem(id: 'pi_37', name: 'Tas ransel / Daypack', category: 'Aksesoris', quantity: 1),
  PackingItem(id: 'pi_38', name: 'Tas plastik zip-lock', category: 'Aksesoris', quantity: 5, notes: 'Untuk basah/kering'),

  // Lainnya
  PackingItem(id: 'pi_39', name: 'Payung lipat / Raincoat', category: 'Lainnya', quantity: 1),
  PackingItem(id: 'pi_40', name: 'Gunting kecil', category: 'Lainnya', quantity: 1),
  PackingItem(id: 'pi_41', name: 'Pen & Buku catatan kecil', category: 'Lainnya', quantity: 1),
];

// ============================================
// HELPER FUNCTIONS
// ============================================

// Mendapatkan destinasi berdasarkan ID
Destination? getDestinationById(String id) {
  try {
    return dummyDestinations.firstWhere((d) => d.id == id);
  } catch (e) {
    return null;
  }
}

// Mendapatkan trip berdasarkan ID
Trip? getTripById(String id) {
  try {
    return dummyTrips.firstWhere((t) => t.id == id);
  } catch (e) {
    return null;
  }
}

// Format rupiah
String formatRupiah(double amount) {
  return 'Rp ${amount.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.')}';
}

// Format tanggal Indonesia
String formatDateIndonesia(DateTime date) {
  const months = [
    'Januari',
    'Februari',
    'Maret',
    'April',
    'Mei',
    'Juni',
    'Juli',
    'Agustus',
    'September',
    'Oktober',
    'November',
    'Desember',
  ];
  return '${date.day} ${months[date.month - 1]} ${date.year}';
}

// Format hari dan tanggal
String formatDayDate(DateTime date) {
  const days = ['Minggu', 'Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu'];
  return '${days[date.weekday % 7]}, ${formatDateIndonesia(date)}';
}