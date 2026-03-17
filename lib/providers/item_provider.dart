
import 'package:flutter/material.dart';
import 'package:nmmart/core/app_config.dart';
import 'package:nmmart/core/dio_client.dart';
import 'package:nmmart/models/item_model.dart';

 class ItemProvider extends ChangeNotifier {
  bool loading = true;
  bool bannerItemsLoading = false;

  List<Map<String, dynamic>> categories = [];
  List<Map<String, dynamic>> allSubCategories = [];
  List<Itemmodel> allItems = [];
  
  List<Map<String, dynamic>> topSellingItems = [];
  List<Map<String, dynamic>> discountItems = [];
  
  // Banner lists
  List<Map<String, dynamic>> banners = []; 
  List<Map<String, dynamic>> currentBannerItems = []; 
  Map<String, dynamic>? selectedBanner; //

  Map<String, dynamic>? selectedCategory;
  Map<String, dynamic>? selectedSubCategory;




List<Itemmodel> _relatedItems = [];
List<Itemmodel> get relatedItems => _relatedItems;

Future<void> fetchRelatedItems(List<int> cartItemIds) async {
  if (cartItemIds.isEmpty) {
    _relatedItems = [];
    notifyListeners();
    return;
  }

  try {
    print("🔍 Fetching related items for cart items: $cartItemIds");
    
    final cartItemCategories = allItems
        .where((item) => cartItemIds.contains(item.id))
        .map((item) => item.dtcode)
        .toSet()
        .toList();
    
    print("📊 Categories from cart items: $cartItemCategories");
    
    _relatedItems = allItems
        .where((item) => 
            cartItemCategories.contains(item.dtcode) && 
            !cartItemIds.contains(item.id))
        .take(10)
        .toList();
    
    if (_relatedItems.length < 5) {
      final topSellingIds = topSellingItems
          .map((m) => m['id'] as int)
          .where((id) => !cartItemIds.contains(id))
          .toList();
      
      final topItems = allItems
          .where((item) => topSellingIds.contains(item.id))
          .take(5)
          .toList();
      
      for (var item in topItems) {
        if (!_relatedItems.any((i) => i.id == item.id)) {
          _relatedItems.add(item);
        }
      }
    }
    
    print(" Found ${_relatedItems.length} related items");
    notifyListeners();
    
  } catch (e) {
    print(" Error fetching related items: $e");
    _relatedItems = [];
  }
}


  List<Map<String, dynamic>> get subCategories {
    if (selectedCategory == null) return [];
    return allSubCategories
        .where((s) => s['category_id'] == selectedCategory!['id'])
        .toList();
  }

  List<Itemmodel> get filteredItems {
    if (selectedSubCategory == null) return [];
    final subCatId = selectedSubCategory!['id'] as int;
    return allItems.where((item) => item.dtcode == subCatId).toList();
  }

  List<Map<String, dynamic>> get bannerSubCategories {
    final filtered = allSubCategories.where((sub) {
      final img = sub['imagename']?.toString()?.trim();
      return img != null && img.isNotEmpty && img != 'null';
    }).toList();
    return filtered;
  }
  
  List<Map<String, dynamic>> get apiBanners {
    return banners.where((banner) => banner['active'] == true).toList();
  }

  Future<void> fetchItems() async {
    loading = true;
    notifyListeners();

    categories.clear();
    allSubCategories.clear();
    allItems.clear();
    discountItems.clear();
    topSellingItems.clear();
    banners.clear();

    try {
      // ─── 1. FETCH BANNERS FROM API ───
      await fetchBanners();
      
      // ─── 2. FETCH CATEGORIES AND SUBCATEGORIES ───
      final resp = await DioClient.dio.get("${AppConfig.shopId}/dhmas");
      final List data = resp.data;

      final Set<int> addedCatIds = {};

      for (var pair in data) {
        if (pair is List && pair.length >= 2) {
          final sub = pair[0] as Map<String, dynamic>;
          final cat = pair[1] as Map<String, dynamic>;

          final catId = cat['id'] as int;
          final catName = (cat['dtname'] as String?)?.trim() ?? 'Others';

          if (!addedCatIds.contains(catId)) {
            addedCatIds.add(catId);
            categories.add({'id': catId, 'name': catName});
          }

          allSubCategories.add({
            'id': sub['id'],
            'name': (sub['dhname'] as String?)?.trim() ?? 'Others',
            'category_id': catId,
            'imagename': sub['imagename'],
          });
        }
      }

      // ─── 3. FETCH ALL ITEMS ───
      final itemsResp = await DioClient.dio.get("${AppConfig.shopId}/item");
      if (itemsResp.data is List) {
        allItems = (itemsResp.data as List)
            .map((e) => Itemmodel.fromJson(e as Map<String, dynamic>))
            .toList();
        
        discountItems = allItems
            .where((item) => (item.discperc ?? 0) > 0)
            .map((item) => _convertToMap(item))
            .take(10)
            .toList();
        
        print(" Discount items count: ${discountItems.length}");
      }

      // ─── 4. FETCH TOP SELLING ITEMS ───
      await fetchTopSellingItems();

      // ─── 5. DEFAULT SELECTION ───
      if (categories.isNotEmpty) {
        selectedCategory = categories.first;
        final subs = subCategories;
        if (subs.isNotEmpty) {
          selectedSubCategory = subs.first;
        }
      }

      print("✅ All data fetched successfully");
      print("📊 API Banners: ${banners.length}");

    } catch (e, stack) {
      debugPrint(" Fetch items error: $e\n$stack");
    }

    loading = false;
    notifyListeners();
  }
  
  Future<void> fetchBanners() async {
    try {
      print("🔍 Fetching banners from API...");
      
      String url = "https://apiretail.billhost.co.in/api/banner/shop/${AppConfig.shopId}";
      print(" Banner URL: $url");
      
      final response = await DioClient.dio.get(url);
      
      if (response.statusCode == 200 && response.data is List) {
        List bannerData = response.data as List;
        print(" Banner data received: ${bannerData.length}");
        
        for (var banner in bannerData) {
          String imageUrlStr = banner['imageUrl'] ?? '';
          List<String> imageUrls = imageUrlStr.split(',').map((e) => e.trim()).toList();
          
          for (var img in imageUrls) {
            if (img.isNotEmpty) {
              banners.add({
                'id': banner['id'],
                'image': img,
                'title': banner['title'] ?? '',
                'link': banner['link'],
                'active': banner['active'] ?? true,
                'displayOrder': banner['displayOrder'] ?? 0,
                'shopid': banner['shopid'],
              });
            }
          }
        }
        
        banners.sort((a, b) => (a['displayOrder'] ?? 0).compareTo(b['displayOrder'] ?? 0));
        
        print(" Total banner images: ${banners.length}");
      } else {
        print(" Failed to fetch banners");
      }
    } catch (e) {
      print(" Banner fetch error: $e");
    }
  }
  
  Future<void> fetchBannerItems(int bannerId) async {
    bannerItemsLoading = true;
    notifyListeners();
    
    try {
      print("🔍 Fetching items for banner ID: $bannerId");
      
      String url = "https://apiretail.billhost.co.in/api/bannerview/$bannerId/${AppConfig.shopId}";
      print("📌 Banner Items URL: $url");
      
      final response = await DioClient.dio.get(url);
      
      if (response.statusCode == 200 && response.data is List) {
        List itemsData = response.data as List;
        print("✅ Banner items received: ${itemsData.length}");
        
        currentBannerItems.clear();
        
        for (var item in itemsData) {
          currentBannerItems.add({
            'banner_item_id': item['banner_item_id'],
            'bannerid': item['bannerid'],
            'banner_title': item['banner_title'] ?? '',
            'banner_image': item['banner_image'] ?? '',
            'display_order': item['display_order'] ?? 0,
            'itemid': item['itemid'],
            'itname': item['itname'] ?? '',
            'imagename': item['imagename'] ?? '',
            'restrate': (item['restrate'] ?? 0).toDouble(),
            'mrp': (item['mrp'] ?? 0).toDouble(),
            'discperc': (item['discperc'] ?? 0).toDouble(),
          });
        }
        
        print("✅ Current banner items count: ${currentBannerItems.length}");
      } else {
        print("❌ Failed to fetch banner items");
        currentBannerItems.clear();
      }
    } catch (e) {
      print("❌ Banner items fetch error: $e");
      currentBannerItems.clear();
    }
    
    bannerItemsLoading = false;
    notifyListeners();
  }
  
  void selectBanner(Map<String, dynamic> banner) {
    selectedBanner = banner;
    fetchBannerItems(banner['id']);
  }
  
  // Helper method to convert Itemmodel to Map for sliders
  Map<String, dynamic> _convertToMap(Itemmodel item) {
    return {
      'id': item.id,
      'itname': item.itname,
      'imagename': item.imagename ?? '',
      'restrate': (item.onlinerate ?? 0) > 0 ? item.onlinerate! : item.mrp,
      'mrp': item.mrp,
      'discperc': item.discperc ?? 0,
    };
  }
 
  Future<void> fetchTopSellingItems() async {
    try {
      print("🔍 Fetching top selling items...");
      
      String url = "https://apiretail.billhost.co.in/RestbillTopSaleItem/${AppConfig.shopId}";
      print(" URL: $url");
      
      final response = await DioClient.dio.get(url);
      
      if (response.statusCode == 200 && response.data is List) {
        List dataList = response.data as List;
        
        List<Map<String, dynamic>> tempList = [];
        
        for (var item in dataList) {
          String itemInfo = item['itemInfo'];
          
          RegExp idReg = RegExp(r'id=(\d+)');
          RegExp nameReg = RegExp(r'itname=([^,]+)');
          RegExp imgReg = RegExp(r'imagename=([^,]+)');
          RegExp rateReg = RegExp(r'restrate=([\d.]+)');
          
          String id = idReg.firstMatch(itemInfo)?.group(1) ?? '0';
          String name = nameReg.firstMatch(itemInfo)?.group(1) ?? 'Unknown';
          String img = imgReg.firstMatch(itemInfo)?.group(1) ?? '';
          String rate = rateReg.firstMatch(itemInfo)?.group(1) ?? '0';
          
          if (img == 'null') img = '';
          
          tempList.add({
            'id': int.parse(id),
            'itname': name.trim(),
            'imagename': img,
            'restrate': double.parse(rate),
            'mrp': double.parse(rate),
            'discperc': 0,
          });
        }
        
        topSellingItems = tempList.take(10).toList();
        print("✅ topSellingItems count: ${topSellingItems.length}");
        notifyListeners();
      } else {
        print(" Failed to fetch data");
      }
    } catch (e) {
      print(" Error: $e");
      topSellingItems = [];
      notifyListeners();
    }
  }

  void selectCategory(Map<String, dynamic> cat) {
    selectedCategory = cat;
    final subs = subCategories;
    selectedSubCategory = subs.isNotEmpty ? subs.first : null;
    notifyListeners();
  }

  void selectSubCategory(Map<String, dynamic> sub) {
    selectedSubCategory = sub;
    notifyListeners();
  }
}
