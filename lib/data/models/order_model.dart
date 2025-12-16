import 'package:isar/isar.dart';

part 'order_model.g.dart';

/// Order Status Enum
enum OrderStatus {
  pending,
  processing,
  shipped,
  delivered,
  cancelled,
}

/// Order Model
/// نموذج الطلب
@collection
class Order {
  Id id = Isar.autoIncrement;

  late String orderNumber;

  late List<OrderItemData> items;

  late double totalAmount;

  @Enumerated(EnumType.name)
  late OrderStatus status;

  late DateTime orderDate;

  DateTime? deliveryDate;

  String? customerName;

  String? customerPhone;

  String? deliveryAddress;

  String? notes;

  // Constructor
  Order({
    this.id = Isar.autoIncrement,
    required this.orderNumber,
    required this.items,
    required this.totalAmount,
    this.status = OrderStatus.pending,
    required this.orderDate,
    this.deliveryDate,
    this.customerName,
    this.customerPhone,
    this.deliveryAddress,
    this.notes,
  });

  // Empty constructor
  Order.empty()
      : orderNumber = '',
        items = [],
        totalAmount = 0.0,
        status = OrderStatus.pending,
        orderDate = DateTime.now();

  // CopyWith
  Order copyWith({
    Id? id,
    String? orderNumber,
    List<OrderItemData>? items,
    double? totalAmount,
    OrderStatus? status,
    DateTime? orderDate,
    DateTime? deliveryDate,
    String? customerName,
    String? customerPhone,
    String? deliveryAddress,
    String? notes,
  }) {
    return Order(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      orderDate: orderDate ?? this.orderDate,
      deliveryDate: deliveryDate ?? this.deliveryDate,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
      notes: notes ?? this.notes,
    );
  }

  // Helper methods
  int get itemsCount => items.length;

  String get formattedTotalAmount => '${totalAmount.toStringAsFixed(2)} ر.س';

  String get statusText {
    switch (status) {
      case OrderStatus.pending:
        return 'قيد الانتظار';
      case OrderStatus.processing:
        return 'قيد المعالجة';
      case OrderStatus.shipped:
        return 'تم الشحن';
      case OrderStatus.delivered:
        return 'تم التسليم';
      case OrderStatus.cancelled:
        return 'ملغي';
    }
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'orderNumber': orderNumber,
      'items': items.map((item) => item.toJson()).toList(),
      'totalAmount': totalAmount,
      'status': status.name,
      'orderDate': orderDate.toIso8601String(),
      'deliveryDate': deliveryDate?.toIso8601String(),
      'customerName': customerName,
      'customerPhone': customerPhone,
      'deliveryAddress': deliveryAddress,
      'notes': notes,
    };
  }

  // From JSON
  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] ?? Isar.autoIncrement,
      orderNumber: json['orderNumber'] ?? '',
      items: (json['items'] as List?)
              ?.map((item) => OrderItemData.fromJson(item))
              .toList() ??
          [],
      totalAmount: (json['totalAmount'] ?? 0.0).toDouble(),
      status: OrderStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => OrderStatus.pending,
      ),
      orderDate: json['orderDate'] != null
          ? DateTime.parse(json['orderDate'])
          : DateTime.now(),
      deliveryDate: json['deliveryDate'] != null
          ? DateTime.parse(json['deliveryDate'])
          : null,
      customerName: json['customerName'],
      customerPhone: json['customerPhone'],
      deliveryAddress: json['deliveryAddress'],
      notes: json['notes'],
    );
  }

  @override
  String toString() {
    return 'Order{id: $id, orderNumber: $orderNumber, totalAmount: $totalAmount, status: $status}';
  }
}

/// Order Item Data (Embedded)
/// بيانات عنصر الطلب
@embedded
class OrderItemData {
  int productId = 0;
  String productName = '';
  double productPrice = 0.0;
  int quantity = 0;

  OrderItemData({
    this.productId = 0,
    this.productName = '',
    this.productPrice = 0.0,
    this.quantity = 0,
  });

  OrderItemData.empty()
      : productId = 0,
        productName = '',
        productPrice = 0.0,
        quantity = 0;

  double get totalPrice => productPrice * quantity;

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'productPrice': productPrice,
      'quantity': quantity,
    };
  }

  factory OrderItemData.fromJson(Map<String, dynamic> json) {
    return OrderItemData(
      productId: json['productId'] ?? 0,
      productName: json['productName'] ?? '',
      productPrice: (json['productPrice'] ?? 0.0).toDouble(),
      quantity: json['quantity'] ?? 0,
    );
  }
}
