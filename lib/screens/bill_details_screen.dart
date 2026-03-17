import 'package:flutter/material.dart';
import 'package:nmmart/providers/auth_provider.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart'; 

class BillDetailsScreen extends StatefulWidget {
  final int shopVno;

  const BillDetailsScreen({Key? key, required this.shopVno}) : super(key: key);

  @override
  State<BillDetailsScreen> createState() => _BillDetailsScreenState();
}

class _BillDetailsScreenState extends State<BillDetailsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => Provider.of<AuthProvider>(context, listen: false)
        .fetchBillDetails(widget.shopVno));
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    if (auth.billItems.isEmpty && !auth.loading) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Invoice Details"),
        ),
        body: const Center(child: Text("No Items Found")),
      );
    }

    final bill = auth.billItems.isNotEmpty ? auth.billItems.first : null;
    final total = bill != null ? bill.billTotal : 0.0;

    // Format date & time safely
    String formattedDateTime = "";
    if (bill != null) {
      try {
        DateTime dt = DateTime.parse("${bill.entryDate} ${bill.entryTime}");
        formattedDateTime = DateFormat('dd MMM yyyy, hh:mm a').format(dt);
      } catch (_) {
        formattedDateTime = "${bill.entryDate} | ${bill.entryTime}";
      }
    }

    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back_ios, color: Colors.white)),
        elevation: 0,
        title: Text(
          "Invoice #${widget.shopVno}",
          style: const TextStyle(color: Colors.white),
        ),
        centerTitle: true,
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
          : Container(
              color: Colors.grey.shade100,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    /// 🔹 Bill Info Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade300,
                            blurRadius: 8,
                            spreadRadius: 2,
                          )
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: const Text(
                              "Billing Details",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),

                          // Customer Address
                          Row(
                            children: [
                              const Icon(Icons.location_on,
                                  size: 18, color: Colors.grey),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  bill?.customerAddress ?? "",
                                  style: const TextStyle(fontSize: 14),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),

                          // Billing Date & Time
                          Row(
                            children: [
                              const Icon(Icons.access_time,
                                  size: 16, color: Colors.grey),
                              const SizedBox(width: 6),
                              Text(
                                formattedDateTime,
                                style: const TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// 🔹 Items Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade300,
                            blurRadius: 8,
                            spreadRadius: 2,
                          )
                        ],
                      ),
                      child: Column(
                        children: [
                          /// Header Row
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                flex: 3,
                                child: Text(
                                  "Item",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  "Qty",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  "Amount",
                                  textAlign: TextAlign.end,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                          const Divider(height: 25),

                          /// Items List
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: auth.billItems.length,
                            separatorBuilder: (_, __) => const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final item = auth.billItems[index];
                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    flex: 3,
                                    child: Text(
                                      item.itemName,
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      "${item.qty} ${item.unitName}",
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      "₹${item.total}",
                                      textAlign: TextAlign.end,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// 🔹 Grand Total Box
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xff66BB6A), Color(0xff2E7D32)],
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Grand Total",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "₹$total",
                            style: const TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

// SizedBox(
//   width: double.infinity,
//   height: 50,
//   child: ElevatedButton.icon(
//     icon: const Icon(Icons.refresh),
//     label: const Text(
//       "Reorder",
//       style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//     ),
//     style: ElevatedButton.styleFrom(
//       backgroundColor: Colors.orange,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(12),
//       ),
//     ),
//     onPressed: () {
//       final cart =
//           Provider.of<CartProvider>(context, listen: false);
//       final itemProvider =
//           Provider.of<ItemProvider>(context, listen: false);

//       cart.reorderFromBill(
//         billItems: auth.billItems,
//         allItems: itemProvider.allItems,
//       );

//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (_) => const CartScreen()),
//       );
//     },
//   ),
// ),



                  ],
                ),
              ),
            ),
    );
  }
}