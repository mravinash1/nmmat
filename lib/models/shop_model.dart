class ShopModel {
  final int id;
  final String email;
  final String password;
  final String cname;
  final String address;

  ShopModel({
    required this.id,
    required this.email,
    required this.password,
    required this.cname,
    required this.address,
  });

  factory ShopModel.fromJson(Map<String, dynamic> json) {
    return ShopModel(
      id: json['id'],
      email: json['email'].toString(),
      password: json['password'].toString(),
      cname: json['cname'] ?? "",
      address: json['address'] ?? "",
    );
  }
}





