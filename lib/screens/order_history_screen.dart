import 'package:flutter/material.dart';
import 'package:nmmart/providers/cart_provider.dart';
import 'package:nmmart/providers/item_provider.dart';
import 'package:nmmart/screens/bill_details_screen.dart';
import 'package:nmmart/screens/cart_screen.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({Key? key}) : super(key: key);

  @override
  State<OrderHistoryScreen> createState() => _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<AuthProvider>(context, listen: false)
            .fetchOrderHistory());
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_ios,color: Colors.white,)),
        title: const Text("Order History",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff4CAF50), Color(0xff2E7D32)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: auth.loading
          ? const Center(child: CircularProgressIndicator())
          : auth.orders.isEmpty
              ? const Center(child: Text("No Orders Found"))
              : Container(
                  color: Colors.grey.shade100,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: auth.orders.length,
                    itemBuilder: (context, index) {
                      final order = auth.orders[index];

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  BillDetailsScreen(
                                      shopVno:
                                          order.shopvno),
                            ),
                          );
                        },
                        child: Container(
                          margin:
                              const EdgeInsets.only(bottom: 15),
                          padding:
                              const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                                BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    Colors.grey.shade300,
                                blurRadius: 8,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [

                              /// 🔹 Top Row (Bill No + Total)
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment
                                        .spaceBetween,
                                children: [
                                  Text(
                                    "Invoice #${order.shopvno}",
                                    style:
                                        const TextStyle(
                                      fontSize: 16,
                                      fontWeight:
                                          FontWeight.bold,
                                      color:
                                          Colors.green,
                                    ),
                                  ),
                                  // Text(
                                  //   "₹${order.totalAmount}",
                                  //   style:
                                  //       const TextStyle(
                                  //     fontSize: 16,
                                  //     fontWeight:
                                  //         FontWeight.bold,
                                  //   ),
                                  // ),

                                  Text(
                                    "View Details",
                                    style:
                                        const TextStyle(
                                      fontSize: 14,
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                  
                                ],
                              ),

                              const SizedBox(height: 8),

                              /// 🔹 Item Name
                              Text(
                                order.itemName,
                                style:
                                    const TextStyle(
                                  fontSize: 14,
                                  fontWeight:
                                      FontWeight.w500,
                                ),
                              ),

                              const SizedBox(height: 6),

                              /// 🔹 Date & Time
                              Row(
                                children: [
                                  const Icon(
                                    Icons.access_time,
                                    size: 16,
                                    color:
                                        Colors.grey,
                                  ),
                                  const SizedBox(
                                      width: 6),
                                  Text(
                                    "${order.entryDate} | ${order.entryTime}",
                                    style:
                                        const TextStyle(
                                      fontSize: 12,
                                      color:
                                          Colors.grey,
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 8),

                              /// 🔹 Bottom Row (Qty + Payment Mode)
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment
                                        .spaceBetween,
                                children: [
                                  Text(
                                    "Qty: ${order.qty}  |  Rate: ₹${order.rate}",
                                    style:
                                        const TextStyle(
                                      fontSize: 13,
                                    ),
                                  ),

                                  // Container(
                                  //   padding:
                                  //       const EdgeInsets.symmetric(
                                  //           horizontal:
                                  //               10,
                                  //           vertical:
                                  //               4),
                                  //   decoration:
                                  //       BoxDecoration(
                                  //     color: order.paymentMode
                                  //                 .toLowerCase() ==
                                  //             "cash"
                                  //         ? Colors.green
                                  //             .shade100
                                  //         : Colors.blue
                                  //             .shade100,
                                  //     borderRadius:
                                  //         BorderRadius
                                  //             .circular(
                                  //                 20),
                                  //   ),
                                  //   child: Text(
                                  //     order.paymentMode,
                                  //     style:
                                  //         TextStyle(
                                  //       fontSize: 12,
                                  //       fontWeight:
                                  //           FontWeight
                                  //               .w500,
                                  //       color: order.paymentMode
                                  //                   .toLowerCase() ==
                                  //               "cash"
                                  //           ? Colors
                                  //               .green
                                  //           : Colors
                                  //               .blue,
                                  //     ),
                                  //   ),
                                  // ),
                                 
                               
                            TextButton(onPressed: (){

                        
      final cart =
          Provider.of<CartProvider>(context, listen: false);
      final itemProvider =
          Provider.of<ItemProvider>(context, listen: false);

      cart.reorderFromBill(
        billItems: auth.billItems,
        allItems: itemProvider.allItems,
      );

      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const CartScreen()),
      );
    

                            }, child: Text('Reorder',style: TextStyle(color: Colors.orange),),)
                                   
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}



