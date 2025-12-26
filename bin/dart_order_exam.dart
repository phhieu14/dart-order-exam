import 'dart:convert';
import 'dart:io';

class Order {
  String item;
  String itemName;
  double price;
  String currency;
  int quantity;

  Order({
    required this.item,
    required this.itemName,
    required this.price,
    required this.currency,
    required this.quantity,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      item: json['Item'],
      itemName: json['ItemName'],
      price: (json['Price'] as num).toDouble(),
      currency: json['Currency'],
      quantity: json['Quantity'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Item': item,
      'ItemName': itemName,
      'Price': price,
      'Currency': currency,
      'Quantity': quantity,
    };
  }
}

void main() {
  String jsonString = '''
  [
    {"Item":"A1000","ItemName":"Iphone 15","Price":1200,"Currency":"USD","Quantity":1},
    {"Item":"A1001","ItemName":"Iphone 16","Price":1500,"Currency":"USD","Quantity":1}
  ]
  ''';

  List<dynamic> data = jsonDecode(jsonString);
  List<Order> orders = data.map((e) => Order.fromJson(e)).toList();

  print('===== DANH SÁCH ĐƠN HÀNG =====');
  showOrders(orders);

  print('\n=== THÊM ĐƠN HÀNG MỚI ===');
  Order newOrder = inputOrder();
  orders.add(newOrder);

  print('\n===== SAU KHI THÊM =====');
  showOrders(orders);

  print('\nNhập tên sản phẩm cần tìm: ');
  String keyword = stdin.readLineSync()!.toLowerCase();

  List<Order> result = orders
      .where((o) => o.itemName.toLowerCase().contains(keyword))
      .toList();

  print('\n===== KẾT QUẢ TÌM KIẾM =====');
  if (result.isEmpty) {
    print('Không tìm thấy đơn hàng.');
  } else {
    showOrders(result);
  }

  saveToFile(orders);
}

void showOrders(List<Order> orders) {
  for (var o in orders) {
    print(
      'Item: ${o.item} | Name: ${o.itemName} | Price: ${o.price} ${o.currency} | Qty: ${o.quantity}',
    );
  }
}

Order inputOrder() {
  print('Item: ');
  String item = stdin.readLineSync()!;

  print('Item Name: ');
  String name = stdin.readLineSync()!;

  print('Price: ');
  double price = double.parse(stdin.readLineSync()!);

  print('Currency: ');
  String currency = stdin.readLineSync()!;

  print('Quantity: ');
  int qty = int.parse(stdin.readLineSync()!);

  return Order(
    item: item,
    itemName: name,
    price: price,
    currency: currency,
    quantity: qty,
  );
}

void saveToFile(List<Order> orders) {
  File file = File('order.json');
  List<Map<String, dynamic>> jsonData = orders.map((o) => o.toJson()).toList();
  file.writeAsStringSync(jsonEncode(jsonData));

  print('\nĐã lưu file order.json');
}
