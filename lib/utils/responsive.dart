// Utilitas responsive untuk menyesuaikan tampilan berdasarkan lebar layar.
// Digunakan di semua halaman dan widget agar tampilan konsisten di mobile, tablet, dan desktop.

import 'package:flutter/material.dart';

// ============================================
// BREAKPOINTS
// ============================================
class AppBreakpoints {
  static const double mobile = 600;
  static const double tablet = 900;
  static const double desktop = 1200;
}

// ============================================
// RESPONSIVE HELPER
// ============================================
class Responsive {
  final BuildContext context;
  final MediaQueryData media;

  Responsive(this.context) : media = MediaQuery.of(context);

  // Ukuran layar
  double get width => media.size.width;
  double get height => media.size.height;

  // Apakah ukuran layar dalam kategori tertentu
  bool get isMobile => width < AppBreakpoints.mobile;
  bool get isTablet => width >= AppBreakpoints.mobile && width < AppBreakpoints.tablet;
  bool get isDesktop => width >= AppBreakpoints.tablet;

  // Orientasi
  bool get isPortrait => media.orientation == Orientation.portrait;
  bool get isLandscape => media.orientation == Orientation.landscape;

  // Padding aman (menghindari notch / status bar)
  EdgeInsets get safePadding => media.viewPadding;

  // Jumlah kolom grid berdasarkan lebar layar
  int get gridCrossAxisCount {
    if (isDesktop) return 4;
    if (isTablet) return 3;
    return 2;
  }

  // Aspek ratio kartu berdasarkan lebar layar
  double get cardAspectRatio {
    if (isDesktop) return 0.85;
    if (isTablet) return 0.82;
    return 0.78;
  }

  // Padding horizontal halaman
  double get pagePadding {
    if (isDesktop) return 32.0;
    if (isTablet) return 24.0;
    return 16.0;
  }

  // Ukuran font responsif
  double fontSize(double baseSize) {
    if (isDesktop) return baseSize * 1.1;
    if (isTablet) return baseSize * 1.05;
    return baseSize;
  }
}

// Extension untuk memudahkan penggunaan Responsive di widget
extension ResponsiveExtension on BuildContext {
  Responsive get responsive => Responsive(this);
}