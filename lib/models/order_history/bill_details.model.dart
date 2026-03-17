// class BillDetailsModel {
//   final String itemName;
//   final double qty;
//   final double rate;
//   final double total;
//   final String unitName;
//   final double billTotal;
//   final String customerAddress;  
//    final String entryDate;
//   final String entryTime;


//   BillDetailsModel({
//     required this.itemName,
//     required this.qty,
//     required this.rate,
//     required this.total,
//     required this.unitName,
//     required this.billTotal,
//     required this.customerAddress,
//       required this.entryDate,
//     required this.entryTime,
//   });

//   factory BillDetailsModel.fromJson(Map<String, dynamic> json) {
//     final sale = json['SaleMasDTO'];

//     return BillDetailsModel(
//       itemName: sale['itname'],
//       qty: (sale['qty'] as num).toDouble(),
//       rate: (sale['rate'] as num).toDouble(),
//       total: (sale['ittotal'] as num).toDouble(),
//       unitName: json['UnitName'] ?? '',
//       billTotal: (sale['totblamt'] as num).toDouble(),
//       customerAddress: sale['custadd1'] ?? '', 
//        entryDate: sale['entrydate'],
//       entryTime: sale['entrytime'], 
//     );
//   }
// }

class BillDetailsModel {
  final int itemId;  // 👈 Add this
  final String itemName;
  final double qty;
  final double rate;
  final double total;
  final String unitName;
  final double billTotal;
  final String customerAddress;  
  final String entryDate;
  final String entryTime;

  BillDetailsModel({
    required this.itemId,  // 👈 Add here
    required this.itemName,
    required this.qty,
    required this.rate,
    required this.total,
    required this.unitName,
    required this.billTotal,
    required this.customerAddress,
    required this.entryDate,
    required this.entryTime,
  });

  factory BillDetailsModel.fromJson(Map<String, dynamic> json) {
    final sale = json['SaleMasDTO'];

    return BillDetailsModel(
      itemId: sale['itemid'] ?? 0,  // 👈 Get from API
      itemName: sale['itname'] ?? '',
      qty: (sale['qty'] as num?)?.toDouble() ?? 0,
      rate: (sale['rate'] as num?)?.toDouble() ?? 0,
      total: (sale['ittotal'] as num?)?.toDouble() ?? 0,
      unitName: json['UnitName'] ?? '',
      billTotal: (sale['totblamt'] as num?)?.toDouble() ?? 0,
      customerAddress: sale['custadd1'] ?? '', 
      entryDate: sale['entrydate'] ?? '',
      entryTime: sale['entrytime'] ?? '', 
    );
  }
}







