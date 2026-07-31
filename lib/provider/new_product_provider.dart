import 'package:flutter/material.dart';
import 'package:my_app/model/create_product_model.dart';
import 'package:my_app/model/new_product_model.dart';
import 'package:my_app/services/product_service.dart';

class NewProductProvider extends ChangeNotifier {
  NewProductProvider({ProductService? apiService})
    : _apiService = apiService ?? ProductService();

  final ProductService _apiService;

  final List<NewProductModel> _products = [];
  final List<NewProductModel> _wishlist = [];
  final List<CategoryModel> _categories = [];

  List<NewProductModel> get products => List.unmodifiable(_products);
  List<NewProductModel> get wishlistItems => List.unmodifiable(_wishlist);
  List<CategoryModel> get categories => List.unmodifiable(_categories);

  bool isLoading = false;
  bool isCategoriesLoading = false;

  Future<void> getProducts() async {
    isLoading = true;
    notifyListeners();

    try {
      final remoteProducts = await _apiService.fetchProducts();
      _products
        ..clear()
        ..addAll(remoteProducts);
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchCategories() async {
    isCategoriesLoading = true;
    notifyListeners();

    try {
      final remoteCategories = await _apiService.fetchCategories();
      _categories
        ..clear()
        ..addAll(remoteCategories);
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isCategoriesLoading = false;
      notifyListeners();
    }
  }

  Future<CreateProductModel?> createProduct(CreateProductModel product) async {
    isLoading = true;
    notifyListeners();

    try {
      final createdProduct = await _apiService.createProduct(product);
      _products.insert(
        0,
        NewProductModel(
          id: createdProduct.id ?? DateTime.now().millisecondsSinceEpoch,
          title: createdProduct.title,
          slug:
              createdProduct.slug ??
              createdProduct.title.toLowerCase().replaceAll(' ', '-'),
          price: createdProduct.price,
          description: createdProduct.description,
          category: CategoryModel(
            id: createdProduct.categoryId,
            name:
                createdProduct.categoryName ??
                'Category ${createdProduct.categoryId}',
            image: createdProduct.categoryImage ?? '',
            slug:
                createdProduct.categorySlug ??
                'category-${createdProduct.categoryId}',
          ),
          images: createdProduct.images,
        ),
      );
      return createdProduct;
    } catch (e) {
      debugPrint(e.toString());
      return null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void toggleWishlist(NewProductModel product) {
    final exists = _wishlist.any((item) => item.id == product.id);

    if (exists) {
      _wishlist.removeWhere((item) => item.id == product.id);
    } else {
      _wishlist.add(product);
    }

    notifyListeners();
  }

  bool isInWishlist(int id) {
    return _wishlist.any((product) => product.id == id);
  }
}
