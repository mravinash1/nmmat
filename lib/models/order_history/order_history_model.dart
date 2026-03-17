class OrderHistoryModel {
  final int id;
  final int shopvno;
  final String entryDate;
  final String entryTime;
  final String itemName;
  final double qty;
  final double rate;
  final double totalAmount;
  final String paymentMode;

  OrderHistoryModel({
    required this.id,
    required this.shopvno,
    required this.entryDate,
    required this.entryTime,
    required this.itemName,
    required this.qty,
    required this.rate,
    required this.totalAmount,
    required this.paymentMode,
  });

  factory OrderHistoryModel.fromJson(Map<String, dynamic> json) {
    final sale = json['SaleMasDTO'];

    return OrderHistoryModel(
      id: sale['id'],
      shopvno: sale['shopvno'],
      entryDate: sale['entrydate'],
      entryTime: sale['entrytime'],
      itemName: sale['itname'],
      qty: (sale['qty'] as num).toDouble(),
      rate: (sale['rate'] as num).toDouble(),
      totalAmount: (sale['totblamt'] as num).toDouble(),
      paymentMode: json['Pay1Name'] ?? '',
    );
  }
}
