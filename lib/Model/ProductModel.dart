class ProductModel {
  late String id;
  late String name;
  late String? imageUrl;
  late String? description;
  late double? price;
  late String? category;
  late String? status;
  late String? createdAt;

  ProductModel({
    required this.id,
    required this.name,
    this.imageUrl,
    this.description,
    this.price,
    this.category,
    this.status,
    this.createdAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? json['tenMon'] ?? '',
      imageUrl: json['imageUrl'] ?? json['ImageUrl'] ?? json['hinhAnh'],
      description: json['description'] ?? json['moTa'],
      price: json['price'] != null ? (json['price'] is num ? json['price'].toDouble() : double.tryParse(json['price'].toString())) : null,
      category: json['category'] ?? json['chuDe'],
      status: json['status'] ?? json['trangThai'],
      createdAt: json['createdAt'] ?? json['ngayTao'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'imageUrl': imageUrl,
      'ImageUrl': imageUrl,
      'description': description,
      'price': price,
      'category': category,
      'status': status,
      'createdAt': createdAt,
    };
  }

  // Getter for ImageUrl (capital I) to match the component usage
  String? get ImageUrl => imageUrl;

  @override
  String toString() {
    return 'ProductModel{id: $id, name: $name, imageUrl: $imageUrl}';
  }
}

