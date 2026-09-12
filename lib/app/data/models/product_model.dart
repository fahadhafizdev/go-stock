class ProductModel {
  final int id;
  final String sku;
  final String? barcode;
  final String name;
  final String category;
  final String unit;
  final int stockCurrent;
  final int minimumStock;
  final String stockStatus;
  final String? description;
  final String status;
  final int version;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ProductModel({
    required this.id,
    required this.sku,
    this.barcode,
    required this.name,
    required this.category,
    required this.unit,
    required this.stockCurrent,
    required this.minimumStock,
    required this.stockStatus,
    this.description,
    required this.status,
    required this.version,
    this.createdAt,
    this.updatedAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int,
      sku: json['sku'] as String,
      barcode: json['barcode'] as String?,
      name: json['name'] as String,
      category: json['category'] as String,
      unit: json['unit'] as String,
      stockCurrent: (json['stock_current'] as num).toInt(),
      minimumStock: (json['minimum_stock'] as num).toInt(),
      stockStatus: json['stock_status'] as String,
      description: json['description'] as String?,
      status: json['status'] as String,
      version: (json['version'] as num).toInt(),
      createdAt: _parseDate(json['created_at']),
      updatedAt: _parseDate(json['updated_at']),
    );
  }

  static DateTime? _parseDate(dynamic value) {
    if (value is! String || value.isEmpty) return null;
    return DateTime.tryParse(value);
  }
}

class PaginationModel {
  final int currentPage;
  final int perPage;
  final int total;
  final int lastPage;
  final bool hasMorePages;

  const PaginationModel({
    required this.currentPage,
    required this.perPage,
    required this.total,
    required this.lastPage,
    required this.hasMorePages,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) {
    return PaginationModel(
      currentPage: (json['current_page'] as num).toInt(),
      perPage: (json['per_page'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      lastPage: (json['last_page'] as num).toInt(),
      hasMorePages: json['has_more_pages'] as bool,
    );
  }
}
