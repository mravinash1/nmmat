
  class CustomerModel {
  final int id;
  final String customerName;
  final String email;
  final String mobileNo;
  final String address;
  final int shopId;

  CustomerModel({
    required this.id,
    required this.customerName,
    required this.email,
    required this.mobileNo,
    required this.address,
    required this.shopId,
  });

  factory CustomerModel.fromJson(Map<String, dynamic> json) {
    return CustomerModel(
      id: json['id'],
      customerName: json['customerName'],
      email: json['email'] ?? '',
      mobileNo: json['mobileNo'],
      address: json['address'] ?? '', 
      shopId: json['shopId'],
    );
  }
  
  }



// void main(){
// String name = "Avinashh";

// Set<String> seen = {};
// Set<String>duplicate = {};

// for(var char in name.split('')){

//   print(char);

//   if(seen.contains(char)){
//     duplicate.add(char);
//   }else{

//     seen.add(char);
//   }
// }


// }

















































