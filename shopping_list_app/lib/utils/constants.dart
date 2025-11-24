import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF6C63FF);
  static const primaryDark = Color(0xFF5A52D5);
  static const background = Color(0xFFF5F7FA);
  static const textPrimary = Color(0xFF2D3142);
  static const textSecondary = Color(0xFF9E9E9E);

  // Category Colors
  static const categoryFood = Color(0xFFFF6B6B);
  static const categoryDrink = Color(0xFF4ECDC4);
  static const categoryElectronic = Color(0xFF95E1D3);
  static const categoryClothing = Color(0xFFFFBE76);
  static const categoryHealth = Color(0xFFF38181);
  static const categoryOther = Color(0xFFAA96DA);
}

class AppCategories {
  static const List<String> categories = [
    'Makanan',
    'Minuman',
    'Elektronik',
    'Pakaian',
    'Kesehatan',
    'Lainnya',
  ];

  static Color getCategoryColor(String category) {
    switch (category) {
      case 'Makanan':
        return AppColors.categoryFood;
      case 'Minuman':
        return AppColors.categoryDrink;
      case 'Elektronik':
        return AppColors.categoryElectronic;
      case 'Pakaian':
        return AppColors.categoryClothing;
      case 'Kesehatan':
        return AppColors.categoryHealth;
      default:
        return AppColors.categoryOther;
    }
  }

  static IconData getCategoryIcon(String category) {
    switch (category) {
      case 'Makanan':
        return Icons.restaurant;
      case 'Minuman':
        return Icons.local_drink;
      case 'Elektronik':
        return Icons.devices;
      case 'Pakaian':
        return Icons.checkroom;
      case 'Kesehatan':
        return Icons.health_and_safety;
      default:
        return Icons.category;
    }
  }
}

class AppStrings {
  static const appTitle = 'Shopping List';
  static const addItem = 'Tambah Item';
  static const editItem = 'Edit Item';
  static const deleteItem = 'Hapus';
  static const save = 'Simpan';
  static const cancel = 'Batal';
  static const emptyStateTitle = 'Belum ada item';
  static const emptyStateSubtitle = 'Tap tombol + untuk menambahkan';
}

class AppFilters {
  static const all = 'Semua';
  static const unpurchased = 'Belum Dibeli';
  static const purchased = 'Sudah Dibeli';
}
