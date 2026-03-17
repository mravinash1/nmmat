import 'package:flutter/material.dart';
import 'package:nmmart/providers/auth_provider.dart';
import 'package:nmmart/providers/item_provider.dart';
import 'package:nmmart/screens/home_screen.dart';
import 'package:nmmart/screens/login_screen.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:nmmart/providers/cart_provider.dart';
import 'package:nmmart/models/item_model.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
           Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));
          },
          child: Icon(Icons.arrow_back_ios)),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black87,
        title: Text(
          "My Cart",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [

         TextButton(onPressed: (){
           Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));



         }, child: Text('Add item',style: TextStyle(color: Colors.red),)),

          if (cart.itemCount > 0)
            TextButton(
              onPressed: () {
                cart.clear();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Cart cleared!"),
                    backgroundColor: Colors.red,
                  ),
                );
              },
              child: Text(
                "Clear All",
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          SizedBox(width: 10),
        ],
      ),

      body: cart.items.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 100,
                    color: Colors.grey[400],
                  ),
                 // SizedBox(height: 20),
                  // Text(
                  //   "Your Order Placed ",
                  //   style: TextStyle(
                  //     fontSize: 22,
                  //     fontWeight: FontWeight.w600,
                  //     color: Colors.grey[700],
                  //   ),
                  // ),
                  SizedBox(height: 10),
                  Text(
                    "Add items to get started",
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                  SizedBox(height: 30),
                  ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.arrow_back_ios, color: Colors.black),
                    label: Text(
                      "Continue Shopping",
                      style: TextStyle(color: Colors.black),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                // Cart Items List
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.all(15),
                    itemCount: cart.items.length,
                    itemBuilder: (context, index) {
                      final cartItem = cart.items[index];
                      final Itemmodel item = cartItem.item;
                      final double price = (item.onlinerate ?? 0) > 0
                          ? item.onlinerate!.toDouble()
                          : item.mrp.toDouble();

                      return Card(
                        elevation: 4,
                        margin: EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(12),
                          child: Row(
                            children: [
                              // Product Image
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: CachedNetworkImage(
                                  imageUrl:
                                      'https://app.billhost.co.in/item/${item.imagename}',
                                  width: 65,
                                  height: 65,
                                  fit: BoxFit.cover,
                                  placeholder: (_, __) =>
                                      Container(color: Colors.grey[200]),
                                  errorWidget: (_, __, ___) => Container(
                                    color: Colors.grey[200],
                                    child: Icon(
                                      Icons.image_not_supported,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 14),

                              // Details
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.itname,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(height: 6),
                                    Text(
                                      "₹${price.toStringAsFixed(price.truncateToDouble() == price ? 0 : 1)} each",
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.green[700],
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    if ((item.onlinerate ?? 0) > 0 &&
                                        item.onlinerate < item.mrp)
                                      Text(
                                        "₹${item.mrp}  ${(((item.mrp - price) / item.mrp) * 100).toStringAsFixed(0)}% off",
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Colors.red[600],
                                          decoration:
                                              TextDecoration.lineThrough,
                                        ),
                                      ),
                                  ],
                                ),
                              ),

                              

                              // Quantity Controls
                              Container(
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Colors.green[50],
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.green),
                                ),
                                child: Row(
                                  children: [
                                    IconButton(
                                      icon: Icon(
                                        Icons.remove,
                                        color: Colors.green[700],
                                        size: 20,
                                      ),
                                      onPressed: () => cart.removeItem(item),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 0,
                                      ),
                                      child: Text(
                                        "${cartItem.quantity}",
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.green[800],
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        Icons.add,
                                        color: Colors.green[700],
                                        size: 20,
                                      ),
                                      onPressed: () => cart.addItem(item),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                    
                    
             _buildRelatedItemsSection(context, cart),




                // Total & Checkout Section
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Items (${cart.itemCount})",
                            style: TextStyle(fontSize: 14),
                          ),
                          Text(
                            "₹${cart.totalAmount.toStringAsFixed(0)}",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                     SizedBox(height: 1),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Delivery Charge",
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                          Text(
                            "Free",
                            style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Divider(height: 10, thickness: 1),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Total Amount",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "₹${cart.totalAmount.toStringAsFixed(0)}",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.green[700],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                       

onPressed: () async {
  final auth = Provider.of<AuthProvider>(context, listen: false);

  if (!auth.isLoggedIn) {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
    );

    if (!auth.isLoggedIn) return;
  }

  final nameController =
      TextEditingController(text: auth.customer?.customerName ?? "");
  final mobileController =
      TextEditingController(text: auth.customer?.mobileNo ?? "");
  final addressController =
      TextEditingController(text: auth.customer?.address ?? "");

  // 📋 Ask Full Details
  final result = await showDialog<Map<String, String>>(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text("Confirm Details"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Full Name"),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: mobileController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: "Mobile Number"),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: addressController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: "Address"),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, {
                "name": nameController.text,
                "mobile": mobileController.text,
                "address": addressController.text,
              });
            },
            child: const Text("Continue"),
          ),
        ],
      );
    },
  );

  if (result == null) return;
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.money, color: Colors.green),
            title: const Text("Cash"),
            onTap: () async {
              Navigator.pop(context);

              final success = await cart.placeOrder(
                paymentCode: 3,
                customerName: result["name"]!,
                customerMobile: result["mobile"]!,
                customerAddress: result["address"]!,
              );

              showResult(context, success);
            },
          ),
          ListTile(
            leading: const Icon(Icons.qr_code, color: Colors.blue),
            title: const Text("UPI"),
            onTap: () async {
              Navigator.pop(context);

              final success = await cart.placeOrder(
                paymentCode: 4,
                customerName: result["name"]!,
                customerMobile: result["mobile"]!,
                customerAddress: result["address"]!,
              );

              showResult(context, success);
            },
          ),
        ],
      );
    },
  );
},





                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 4,
                          ),
                          child: Text(
                            "Place Order",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  void showResult(BuildContext context, bool success) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(success ? "Order Placed " : "Order Failed "),
        backgroundColor: success ? Colors.green : Colors.red,
      ),
    );
  }

Widget _buildRelatedItemsSection(BuildContext context, CartProvider cart) {
  final itemProvider = Provider.of<ItemProvider>(context);
  
  WidgetsBinding.instance.addPostFrameCallback((_) {
    final cartItemIds = cart.items.map((ci) => ci.item.id).toList();
    itemProvider.fetchRelatedItems(cartItemIds);
  });
  
  if (itemProvider.relatedItems.isEmpty) {
    return SizedBox.shrink(); 
  }
  
  return Container(
    height: 200,
    margin: EdgeInsets.symmetric(vertical: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Icon(Icons.recommend, color: Colors.orange, size: 20),
              SizedBox(width: 6),
              Text(
                "You May Also Like",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 8),
        Expanded(
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: 12),
            itemCount: itemProvider.relatedItems.length,
            itemBuilder: (context, index) {
              final item = itemProvider.relatedItems[index];
              return _buildRelatedItemCard(context, item, cart);
            },
          ),
        ),
      ],
    ),
  );
}



Widget _buildRelatedItemCard(BuildContext context, Itemmodel item, CartProvider cart) {
  final price = (item.onlinerate ?? 0) > 0
      ? item.onlinerate!.toDouble()
      : item.mrp.toDouble();
  
  final hasDiscount = (item.onlinerate ?? 0) > 0 && item.onlinerate! < item.mrp;
  
  final imageUrl = item.imagename != null && item.imagename!.isNotEmpty
      ? 'https://app.billhost.co.in/item/${item.imagename}'
      : '';
  
  return Container(
    width: 125,
    margin: EdgeInsets.only(right: 10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 6,
          offset: Offset(0, 2),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image
        Expanded(
          flex: 3,
          child: ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            child: CachedNetworkImage(
              imageUrl: imageUrl,
              width: double.infinity,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(color: Colors.grey[200]),
              errorWidget: (_, __, ___) => Container(
                color: Colors.grey[200],
                child: Icon(Icons.image_not_supported, color: Colors.grey),
              ),
            ),
          ),
        ),
        
        // Details
        Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.itname,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
              ),
              SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    "₹${price.toStringAsFixed(0)}",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.green[700],
                    ),
                  ),
                  if (hasDiscount) ...[
                    SizedBox(width: 4),
                    Text(
                      "₹${item.mrp.toStringAsFixed(0)}",
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ],
              ),
              SizedBox(height: 6),
              SizedBox(
                width: double.infinity,
                height: 32,
                child: ElevatedButton(
                  onPressed: () {
                    cart.addItem(item);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${item.itname} added to cart"),
                        backgroundColor: Colors.green,
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    padding: EdgeInsets.zero,
                  ),
                  child: Text(
                    "ADD",
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}



}
