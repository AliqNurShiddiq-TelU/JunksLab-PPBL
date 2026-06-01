import 'package:flutter/material.dart';

/// App-wide colors configuration
class AppColors {
  // Primary Colors
  static const Color primary = Color(0xFF006B23);
  static const Color primaryLight = Color(0xFF1C8634);
  static const Color primaryDark = Color(0xFF004316);
  static const Color primaryContainer = Color(0xFFF7FFF1);

  // Secondary Colors
  static const Color secondary = Color(0xFF556B63);
  static const Color secondaryLight = Color(0xFF707E76);

  // Neutral Colors
  static const Color background = Color(0xFFF7FAF5);
  static const Color surface = Color(0xFFF7FAF5);
  static const Color surfaceVariant = Color(0xFFEEF2EC);
  static const Color outlineVariant = Color(0xFFD1D7D2);

  // Text Colors
  static const Color textPrimary = Color(0xFF191C1A);
  static const Color textSecondary = Color(0xFF3F4A3D);
  static const Color textTertiary = Color(0xFF6F7A6C);
  static const Color textHint = Color(0xFFBECABA);

  // Status Colors
  static const Color success = Color(0xFF006B23);
  static const Color warning = Color(0xFFFFA500);
  static const Color error = Color(0xFFCC0000);
  static const Color info = Color(0xFF0066CC);
  static const Color pending = Color(0xFFFFA500);
  static const Color inTransit = Color(0xFF0066CC);
  static const Color completed = Color(0xFF00AA00);
  static const Color cancelled = Color(0xFFCC0000);

  // Other
  static const Color white = Colors.white;
  static const Color divider = Color(0xFFEEF2EC);
}

/// App-wide typography configuration
class AppTypography {
  // Font family
  static const String fontFamily = 'Inter';

  // Headline styles
  static const TextStyle headline1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle headline2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const TextStyle headline3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  // Body styles
  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
  );

  // Label styles
  static const TextStyle labelLarge = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static const TextStyle labelMedium = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
  );

  static const TextStyle labelSmall = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
  );
}

/// App-wide spacing configuration
class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
}

/// App-wide border radius configuration
class AppRadius {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double full = 999;
}

/// App-wide string constants
class AppStrings {
  // App Info
  static const String appName = 'JunksLab';
  static const String appTitle = 'Aplikasi Manajemen Distribusi Limbah Organik';

  // Navigation
  static const String navDashboard = 'Dashboard';
  static const String navRiwayat = 'Riwayat';
  static const String navWallet = 'Wallet';
  static const String navProfile = 'Profil';

  // Common Actions
  static const String btnSave = 'Simpan';
  static const String btnCancel = 'Batalkan';
  static const String btnDelete = 'Hapus';
  static const String btnEdit = 'Edit';
  static const String btnClose = 'Tutup';
  static const String btnBack = 'Kembali';

  // Dialogs & Messages
  static const String msgLoading = 'Sedang memuat...';
  static const String msgEmpty = 'Tidak ada data';
  static const String msgError = 'Terjadi kesalahan';
  static const String msgSuccess = 'Berhasil';
  static const String msgConfirmDelete = 'Apakah Anda yakin ingin menghapus?';

  // Waste Items
  static const String wasteCategory1 = 'Sisa Makanan Matang';
  static const String wasteCategory2 = 'Potongan Sayur Mentah';
  static const String wasteWeight = 'Berat (kg)';
  static const String wasteDescription = 'Deskripsi';

  // Status
  static const String statusPending = 'Menunggu Penjemput';
  static const String statusClaimed = 'Sudah Diklaim';
  static const String statusInTransit = 'Sedang Dijemput';
  static const String statusCompleted = 'Selesai';
  static const String statusCancelled = 'Dibatalkan';
}

/// App-wide asset paths
class AppAssets {
  static const String iconsPath = 'assets/icons/';
  static const String imagesPath = 'assets/images/';
  static const String lottiesPath = 'assets/lotties/';
}
