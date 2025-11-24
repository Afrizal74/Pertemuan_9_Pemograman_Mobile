import 'package:flutter/material.dart';
import '../models/shopping_item.dart';
import '../services/shopping_service.dart';
import '../utils/constants.dart';
import '../widgets/statistics_card.dart';
import '../widgets/shopping_item_card.dart';
import '../widgets/empty_state.dart';
import '../widgets/item_form_dialog.dart';

class ShoppingListScreen extends StatefulWidget {
  const ShoppingListScreen({super.key});

  @override
  State<ShoppingListScreen> createState() => _ShoppingListScreenState();
}

class _ShoppingListScreenState extends State<ShoppingListScreen> {
  final ShoppingService _service = ShoppingService();
  List<ShoppingItem> _items = [];
  String _selectedFilter = AppFilters.all;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  // Load items dari service
  Future<void> _loadItems() async {
    setState(() => _isLoading = true);
    final items = await _service.loadItems();
    setState(() {
      _items = items;
      _isLoading = false;
    });
  }

  // Save items menggunakan service
  Future<void> _saveItems() async {
    await _service.saveItems(_items);
  }

  // Tambah atau update item
  void _saveItem(ShoppingItem item) {
    setState(() {
      final index = _items.indexWhere((i) => i.id == item.id);
      if (index != -1) {
        _items[index] = item;
      } else {
        _items.insert(0, item);
      }
    });
    _saveItems();
  }

  // Hapus item
  void _deleteItem(ShoppingItem item) {
    final deletedItem = item;
    final deletedIndex = _items.indexOf(item);

    setState(() {
      _items.remove(item);
    });
    _saveItems();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${item.name} dihapus'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              _items.insert(deletedIndex, deletedItem);
            });
            _saveItems();
          },
        ),
      ),
    );
  }

  // Toggle status pembelian
  void _togglePurchased(ShoppingItem item) {
    setState(() {
      final index = _items.indexOf(item);
      _items[index] = item.copyWith(isPurchased: !item.isPurchased);
    });
    _saveItems();
  }

  // Filter items
  List<ShoppingItem> _getFilteredItems() {
    switch (_selectedFilter) {
      case AppFilters.unpurchased:
        return _items.where((item) => !item.isPurchased).toList();
      case AppFilters.purchased:
        return _items.where((item) => item.isPurchased).toList();
      default:
        return _items;
    }
  }

  // Statistik
  int get _totalItems => _items.length;
  int get _purchasedItems => _items.where((item) => item.isPurchased).length;
  int get _unpurchasedItems => _items.where((item) => !item.isPurchased).length;

  // Show form dialog
  void _showFormDialog({ShoppingItem? item}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ItemFormDialog(item: item, onSave: _saveItem),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredItems = _getFilteredItems();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          AppStrings.appTitle,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions: [
          // Filter button
          PopupMenuButton<String>(
            icon: const Icon(Icons.filter_list, color: AppColors.primary),
            onSelected: (value) {
              setState(() => _selectedFilter = value);
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: AppFilters.all,
                child: Text(AppFilters.all),
              ),
              const PopupMenuItem(
                value: AppFilters.unpurchased,
                child: Text(AppFilters.unpurchased),
              ),
              const PopupMenuItem(
                value: AppFilters.purchased,
                child: Text(AppFilters.purchased),
              ),
            ],
          ),
          // More options
          PopupMenuButton(
            icon: const Icon(Icons.more_vert, color: AppColors.primary),
            itemBuilder: (context) => [
              PopupMenuItem(
                child: const Row(
                  children: [
                    Icon(Icons.delete_sweep, size: 20, color: Colors.red),
                    SizedBox(width: 8),
                    Text('Hapus Semua', style: TextStyle(color: Colors.red)),
                  ],
                ),
                onTap: () => _showClearDialog(),
              ),
            ],
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Statistics Card
                StatisticsCard(
                  totalItems: _totalItems,
                  purchasedItems: _purchasedItems,
                  unpurchasedItems: _unpurchasedItems,
                ),

                // Filter indicator
                if (_selectedFilter != AppFilters.all)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        Chip(
                          label: Text('Filter: $_selectedFilter'),
                          backgroundColor: AppColors.primary.withOpacity(0.1),
                          deleteIcon: const Icon(Icons.close, size: 18),
                          onDeleted: () {
                            setState(() => _selectedFilter = AppFilters.all);
                          },
                        ),
                      ],
                    ),
                  ),

                // Items list
                Expanded(
                  child: filteredItems.isEmpty
                      ? const EmptyState()
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: filteredItems.length,
                          itemBuilder: (context, index) {
                            final item = filteredItems[index];
                            return ShoppingItemCard(
                              item: item,
                              onToggle: () => _togglePurchased(item),
                              onEdit: () => _showFormDialog(item: item),
                              onDelete: () => _deleteItem(item),
                            );
                          },
                        ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showFormDialog(),
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add),
        label: const Text(AppStrings.addItem),
      ),
    );
  }

  void _showClearDialog() {
    Future.delayed(Duration.zero, () {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Hapus Semua Item?'),
          content: const Text(
            'Apakah Anda yakin ingin menghapus semua item? Tindakan ini tidak dapat dibatalkan.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                setState(() => _items.clear());
                _service.clearAllItems();
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Semua item telah dihapus')),
                );
              },
              child: const Text('Hapus', style: TextStyle(color: Colors.red)),
            ),
          ],
        ),
      );
    });
  }
}
