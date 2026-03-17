import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:nmmart/providers/auth_provider.dart';
import 'package:nmmart/screens/login_screen.dart';
import 'package:nmmart/screens/order_history_screen.dart';
import 'package:nmmart/widgets/colors.dart';
import 'package:nmmart/widgets/custom_loder.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:badges/badges.dart' as badges;
import 'package:nmmart/providers/item_provider.dart';
import 'package:nmmart/providers/cart_provider.dart';
import 'package:nmmart/models/item_model.dart';
import 'package:nmmart/screens/cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ItemProvider>(context, listen: false).fetchItems();
    });

    _searchController.addListener(() {
      setState(() => _searchQuery = _searchController.text.toLowerCase());
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  double getPrice(Itemmodel item) {
    return (item.onlinerate ?? 0) > 0
        ? item.onlinerate!.toDouble()
        : item.mrp.toDouble();
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context);

    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          centerTitle: true,
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              radius: 22,
              backgroundImage: AssetImage('assets/nmmartlogo.jpeg'),
            ),
          ),
          title: Text(
            'NM Mart',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: badges.Badge(
                badgeContent: Text(
                  cart.itemCount.toString(),
                  style: const TextStyle(color: AppColors.white, fontSize: 11),
                ),
                showBadge: cart.itemCount > 0,
                badgeStyle: const badges.BadgeStyle(badgeColor: AppColors.red),
                child: IconButton(
                  icon: Icon(
                    Icons.shopping_cart_outlined,
                    size: 26,
                    color: Colors.green[700],
                  ),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  ),
                ),
              ),
            ),
            CircleAvatar(
              backgroundColor: Colors.white,
              child: Builder(
                builder: (context) {
                  return IconButton(
                    icon: Icon(Icons.person_2_rounded, color: Colors.black),
                    onPressed: () {
                      Scaffold.of(context).openEndDrawer();
                    },
                  );
                },
              ),
            ),
            const SizedBox(width: 8),
          ],
        ),
        endDrawer: _buildDrawer(),
        body: Consumer<ItemProvider>(
          builder: (context, prov, child) {
            if (prov.loading) {
              return const CustomLogoLoader();
            }

            final currentItems = prov.filteredItems
                .where((i) => i.itname.toLowerCase().contains(_searchQuery))
                .toList();



            return CustomScrollView(
              slivers: [
                // Search Bar
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 6),
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: "Search products...",
                        prefixIcon: Icon(Icons.search, color: Colors.green[700]),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(vertical: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Colors.green,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // 1. Banner Carousel
                
                // if (prov.bannerSubCategories.isNotEmpty)
                //   SliverToBoxAdapter(
                //     child: Padding(
                //       padding: const EdgeInsets.only(top: 2, bottom: 4),
                //       child: CarouselSlider(
                //         options: CarouselOptions(
                //           height: 110,
                //           autoPlay: true,
                //           autoPlayInterval: const Duration(seconds: 4),
                //           autoPlayAnimationDuration: const Duration(milliseconds: 800),
                //           enlargeCenterPage: true,
                //           enlargeFactor: 0.15,
                //           viewportFraction: 0.9,
                //           initialPage: 0,
                //           enableInfiniteScroll: true,
                //         ),
                //         items: prov.bannerSubCategories.map((sub) {
                //           final imageName = sub['imagename']?.toString() ?? '';
                //           final imageUrl = 'https://app.billhost.co.in/dishhead/$imageName';

                //           return GestureDetector(
                //             onTap: () => prov.selectSubCategory(sub),
                //             child: Container(
                //               margin: const EdgeInsets.symmetric(horizontal: 4),
                //               decoration: BoxDecoration(
                //                 borderRadius: BorderRadius.circular(10),
                //                 boxShadow: [
                //                   BoxShadow(
                //                     color: Colors.black.withOpacity(0.1),
                //                     blurRadius: 6,
                //                     offset: const Offset(0, 2),
                //                   ),
                //                 ],
                //               ),
                //               child: ClipRRect(
                //                 borderRadius: BorderRadius.circular(10),
                //                 child: s
                //                 CachedNetworkImage(
                //                   imageUrl: imageUrl,
                //                   fit: BoxFit.cover,
                //                   width: double.infinity,
                //                   placeholder: (context, url) => Container(
                //                     color: Colors.grey[200],
                //                     child: const Center(
                //                       child: CircularProgressIndicator(strokeWidth: 2),
                //                     ),
                //                   ),
                //                   errorWidget: (context, url, error) => Container(
                //                     color: Colors.grey[300],
                //                     child: const Icon(
                //                       Icons.image_not_supported,
                //                       color: Colors.grey,
                //                       size: 40,
                //                     ),
                //                   ),
                //                 ),
                //               ),
                //             ),
                //           );
                //         }).toList(),
                //       ),
                //     ),
                //   ),



if (prov.apiBanners.isNotEmpty)
  SliverToBoxAdapter(
    child: Padding(
      padding: const EdgeInsets.only(top: 2, bottom: 4),
      child: CarouselSlider(
        options: CarouselOptions(
          height: 130,
          autoPlay: true,
          viewportFraction: 0.9,
        ),
        items: prov.apiBanners.map((banner) {
          final imageName = banner['image']?.toString() ?? '';
          final imageUrl = 'https://app.billhost.co.in/dishtype/$imageName';
          

          return GestureDetector(
            onTap: () {
              prov.selectBanner(banner);
              
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Showing: ${banner['title']}"),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (_, __) => Container(color: Colors.grey[200]),
                  errorWidget: (_, __, ___) => Container(
                    color: Colors.grey[300],
                    child: Center(
                      child: Text(
                        banner['title'] ?? 'Banner',
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    ),
  ),


  

if (prov.selectedBanner != null)
  SliverToBoxAdapter(
    child: Container(
      height: 150,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Text(
                  prov.selectedBanner!['title'] ?? 'Special Offers',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () {
                    // Clear selection
                    prov.selectedBanner = null;
                    prov.currentBannerItems.clear();
                    prov.notifyListeners();
                  },
                  child: const Text('Close'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: prov.bannerItemsLoading
                ? const Center(child: CircularProgressIndicator())
                : prov.currentBannerItems.isEmpty
                    ? const Center(child: Text('No items in this banner'))
                    : ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        itemCount: prov.currentBannerItems.length,
                        itemBuilder: (context, index) {
                          final item = prov.currentBannerItems[index];
                          
                          final bannerImage = item['banner_image']?.split(',').first ?? '';
                          final bannerUrl = 'https://app.billhost.co.in/dishtype/$bannerImage';
                          
                          final itemImage = item['imagename'] ?? '';
                          final itemUrl = 'https://app.billhost.co.in/item/$itemImage';

                          return Container(
                            width: 280,
                            margin: const EdgeInsets.only(right: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Stack(
                              children: [
                                // Background Banner Image
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: CachedNetworkImage(
                                    imageUrl: bannerUrl,
                                    height: double.infinity,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                    errorWidget: (_, __, ___) => Container(
                                      color: Colors.green[100],
                                    ),
                                  ),
                                ),
                                
                                // Dark Overlay
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [Colors.transparent, Colors.black54],
                                    ),
                                  ),
                                ),
                                
                                // Content
                                Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Row(
                                        children: [
                                          // Small Item Image
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(8),
                                            child: Container(
                                              width: 50,
                                              height: 50,
                                              color: Colors.white,
                                              child: CachedNetworkImage(
                                                imageUrl: itemUrl,
                                                fit: BoxFit.cover,
                                                errorWidget: (_, __, ___) => const Icon(
                                                  Icons.image_not_supported,
                                                  size: 30,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          
                                          // Item Details
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  item['itname'] ?? '',
                                                  style: const TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  maxLines: 2,
                                                ),
                                                const SizedBox(height: 4),
                                                Row(
                                                  children: [
                                                    Text(
                                                      "₹${item['restrate'].toStringAsFixed(0)}",
                                                      style: const TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 16,
                                                        fontWeight: FontWeight.bold,
                                                      ),
                                                    ),
                                                    if (item['mrp'] > item['restrate']) ...[
                                                      const SizedBox(width: 6),
                                                      Text(
                                                        "₹${item['mrp'].toStringAsFixed(0)}",
                                                        style: TextStyle(
                                                          color: Colors.white70,
                                                          fontSize: 12,
                                                          decoration: TextDecoration.lineThrough,
                                                        ),
                                                      ),
                                                    ],
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                
                                // Discount Tag
                                if (item['discperc'] > 0)
                                  Positioned(
                                    top: 10,
                                    right: 10,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: Colors.red,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        "${item['discperc'].toStringAsFixed(0)}% OFF",
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    ),
  ),

                // 2. Frequently Bought Slider
                // if (prov.topSellingItems.isNotEmpty)
                //   SliverToBoxAdapter(
                //     child: _buildHorizontalCarousel(
                //       title: "Frequently Bought",
                //       icon: Icons.whatshot,
                //       iconColor: Colors.orange,
                //       items: prov.topSellingItems,
                //       isDiscount: false,
                //     ),
                //   ),

                // 3. Discount Items Slider
                // if (prov.discountItems.isNotEmpty)
                //   SliverToBoxAdapter(
                //     child: _buildHorizontalCarousel(
                //       title: " Discount Items",
                //       icon: Icons.local_offer,
                //       iconColor: Colors.red,
                //       items: prov.discountItems,
                //       isDiscount: true,
                //     ),
                //   ),

                // Categories Chips
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 4, bottom: 2),
                    child: SizedBox(
                      height: 40,
                      child: _buildCategoryChips(prov),
                    ),
                  ),
                ),

                // Sub Categories Chips
                if (prov.subCategories.isNotEmpty)
                  SliverToBoxAdapter(
                    child: Container(
                      height: 35,
                      color: Colors.grey[50],
                      child: _buildSubCategoryChips(prov),
                    ),
                  ),

                // Product Grid - 
                if (currentItems.isEmpty)
                  const SliverFillRemaining(
                    child: Center(
                      child: Text(
                        "No items found",
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: const EdgeInsets.all(8),
                    sliver: SliverGrid(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.80,
                        crossAxisSpacing: 6,
                        mainAxisSpacing: 6,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final item = currentItems[index];
                          return _buildProductCard(item);
                        },
                        childCount: currentItems.length,
                      ),
                    ),
                  ),
                  if (prov.topSellingItems.isNotEmpty)
                  SliverToBoxAdapter(
                    child: _buildHorizontalCarousel(
                      title: "Frequently Bought",
                      icon: Icons.whatshot,
                      iconColor: Colors.orange,
                      items: prov.topSellingItems,
                      isDiscount: false,
                    ),
                  ),



                     if (prov.discountItems.isNotEmpty)
                  SliverToBoxAdapter(
                    child: _buildHorizontalCarousel(
                      title: " Discount Items",
                      icon: Icons.local_offer,
                      iconColor: Colors.red,
                      items: prov.discountItems,
                      isDiscount: true,
                    ),
                  ),



                
              ],
            );
          },
        ),
      ),
    );
  }

  // Drawer Widget
  Widget _buildDrawer() {
    return Drawer(
      width: 250,
      elevation: 40,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.green.withOpacity(0.9)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 35,
                  backgroundImage: AssetImage('assets/nmmartlogo.jpeg'),
                ),
                const SizedBox(height: 10),
                //   Text(
                //   "NM Mart",
                //   style: TextStyle(color: Colors.white, fontSize: 18),
                // ),

                Consumer<AuthProvider>(builder: (context , data,child){
                  return Text(data.customer?.customerName??'NM Mart',style: TextStyle(color: Colors.white),);
                }),
                
                // const Text(
                //   "nmmart@gmail.com",
                //   style: TextStyle(color: Colors.white70),
                // ),

                Consumer<AuthProvider>(builder: (context , data, child){
                  return Text(data.customer?.email ?? 'supportnmmart@gmail.com',style: TextStyle(color: Colors.white),);
                })

                
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text("Order History"),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=>OrderHistoryScreen()));
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Settings"),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.person_2, color: Colors.black),
            title: const Text("Login"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) =>  LoginScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.black),
            title: const Text("Logout"),
            onTap: () {
              final auth = Provider.of<AuthProvider>(context, listen: false);
              auth.logout();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) =>  LoginScreen()),
                (route) => true,
              );
            },
          ),
        ],
      ),
    );
  }

  // Horizontal Carousel Builder
  Widget _buildHorizontalCarousel({
    required String title,
    required IconData icon,
    required Color iconColor,
    required List items,
    required bool isDiscount,
  }) {
    return Container(
      height: 135,
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Icon(icon, color: iconColor, size: 16),
                const SizedBox(width: 4),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: CarouselSlider.builder(
              options: CarouselOptions(
                height: 110,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 3),
                autoPlayAnimationDuration: const Duration(milliseconds: 800),
                enlargeCenterPage: true,
                enlargeFactor: 0.15,
                viewportFraction: 0.55,
                initialPage: 0,
                enableInfiniteScroll: true,
              ),
              itemCount: items.length,
              itemBuilder: (context, index, realIndex) {
                final item = items[index];
                return _buildCarouselItem(item, isDiscount);
              },
            ),
          ),
        ],
      ),
    );
  }

  // Carousel Item Builder
  Widget _buildCarouselItem(dynamic item, bool isDiscount) {
    String imageUrl = '';
    bool hasImage = false;
    
    if (item['imagename'] != null && item['imagename'].toString().isNotEmpty) {
      imageUrl = 'https://app.billhost.co.in/item/${item['imagename']}';
      hasImage = true;
    }

    int discountPercent = isDiscount ? (item['discperc'] ?? 0).toInt() : 0;
    double originalPrice = (item['mrp'] ?? 0).toDouble();
    double discountedPrice = (item['restrate'] ?? 0).toDouble();

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 3),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: hasImage
                ? CachedNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      color: Colors.grey[200],
                      child: const Center(
                        child: CircularProgressIndicator(strokeWidth: 1.5),
                      ),
                    ),
                    errorWidget: (_, __, ___) => _buildSmallNoImagePlaceholder(),
                  )
                : _buildSmallNoImagePlaceholder(),
          ),

          // Discount Tag
          if (isDiscount && discountPercent > 0)
            Positioned(
              top: 4,
              left: 4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.red.withOpacity(0.5),
                      blurRadius: 3,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Text(
                  "$discountPercent% OFF",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

          // Gradient Overlay
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.6),
                ],
              ),
            ),
          ),

          // Text Content
          Positioned(
            bottom: 6,
            left: 6,
            right: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['itname'] ?? '',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 1),
                Row(
                  children: [
                    Text(
                      "₹${discountedPrice.toStringAsFixed(0)}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (isDiscount && originalPrice > discountedPrice) ...[
                      const SizedBox(width: 4),
                      Text(
                        "₹${originalPrice.toStringAsFixed(0)}",
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 8,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Category Chips
  Widget _buildCategoryChips(ItemProvider prov) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      itemCount: prov.categories.length,
      itemBuilder: (_, i) {
        final cat = prov.categories[i];
        final selected = prov.selectedCategory?['id'] == cat['id'];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: FilterChip(
            selected: selected,
            onSelected: (_) => prov.selectCategory(cat),
            showCheckmark: false,
            selectedColor: Colors.white.withOpacity(0.9),
            backgroundColor: Colors.grey[100],
            shape: StadiumBorder(
              side: BorderSide(
                color: selected ? Colors.green : Colors.transparent,
                width: 1.5,
              ),
            ),
            label: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: CachedNetworkImage(
                    imageUrl: 'https://app.billhost.co.in/dishtype/${cat['imagename'] ?? ''}',
                    height: 20,
                    width: 20,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      height: 20,
                      width: 20,
                      color: Colors.grey.shade300,
                    ),
                    errorWidget: (_, __, ___) => Icon(
                      Icons.category,
                      size: 16,
                      color: selected ? Colors.green : Colors.black,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  cat['name'],
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: selected ? Colors.green : Colors.black87,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Sub Category Chips
  Widget _buildSubCategoryChips(ItemProvider prov) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      itemCount: prov.subCategories.length,
      itemBuilder: (_, i) {
        final sub = prov.subCategories[i];
        final selected = prov.selectedSubCategory?['id'] == sub['id'];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: FilterChip(
            label: Text(
              sub['name'],
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w400),
            ),
            selected: selected,
            onSelected: (_) => prov.selectSubCategory(sub),
            showCheckmark: false,
            selectedColor: Colors.white.withOpacity(0.9),
            backgroundColor: Colors.white,
            shape: StadiumBorder(
              side: BorderSide(
                color: selected ? Colors.green : Colors.transparent,
                width: 1.5,
              ),
            ),
            labelStyle: TextStyle(
              color: selected ? Colors.green : Colors.black87,
              fontSize: 11,
            ),
          ),
        );
      },
    );
  }

  // Product Card Builder
  Widget _buildProductCard(Itemmodel item) {
    final cart = Provider.of<CartProvider>(context, listen: false);
    final price = getPrice(item);
    final imageUrl = item.imagename != null && item.imagename!.isNotEmpty
        ? 'https://app.billhost.co.in/item/${item.imagename}'
        : '';
    final hasDiscount = (item.onlinerate ?? 0) > 0 && item.onlinerate! < item.mrp;

    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        final cartItem = cart.items.firstWhere(
          (c) => c.item.id == item.id,
          orElse: () => CartItem(item: item, quantity: 0),
        );

        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image
              Expanded(
                flex: 3,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  child: CachedNetworkImage(
                    imageUrl: imageUrl,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: Colors.grey.shade200,
                      child: const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: Colors.grey.shade200,
                      child: const Icon(
                        Icons.image_not_supported,
                        color: Colors.grey,
                        size: 30,
                      ),
                    ),
                  ),
                ),
              ),

              // Product Details
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        item.itname,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          height: 1.2,
                        ),
                      ),
                    //  const SizedBox(height: ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            "₹${price.toStringAsFixed(0)}",
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2E7D32),
                            ),
                          ),
                          if (hasDiscount) ...[
                            const SizedBox(width: 4),
                            Text(
                              "₹${item.mrp.toStringAsFixed(0)}",
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey[600],
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          
                           if (hasDiscount) ...[
                        const SizedBox(height: 2),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 1,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFEBEE),
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: Text(
                            "${((item.mrp - price) / item.mrp * 100).toStringAsFixed(0)}% OFF",
                            style: const TextStyle(
                              color: Color(0xFFD32F2F),
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],

                          ],
                        ],
                      ),


                        Align(
                alignment: AlignmentGeometry.centerRight,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: cartItem.quantity == 0
                      ? SizedBox(
                         // width: double.infinity,
                          height: 30,
                          child: ElevatedButton(
                            onPressed: () => cart.addItem(item),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.green,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                                side: const BorderSide(color: Colors.green),
                              ),
                              padding: EdgeInsets.zero,
                            ),
                            child: const Text(
                              "ADD",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )
                      : Container(
                          height: 30,
                          width: 110,
                          decoration: BoxDecoration(
                            color: Colors.green[50],
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: Colors.green, width: 1),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove, size: 16, color: Colors.green),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(minWidth: 28),
                                onPressed: () => cart.removeItem(item),
                              ),
                              Text(
                                "${cartItem.quantity}",
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green[800],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.add, size: 16, color: Colors.green),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(minWidth: 28),
                                onPressed: () => cart.addItem(item),
                              ),
                            ],
                          ),
                        ),
                ),
              ),


                


                    ],
                  ),
                ),
              ),



            ],
          ),
        );
      },
    );
  }

  // No Image Placeholder
  Widget _buildSmallNoImagePlaceholder() {
    return Container(
      color: const Color(0xFFF0F0F0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              size: 24,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 2),
            Text(
              'No image',
              style: TextStyle(
                fontSize: 8,
                color: Colors.grey[500],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
