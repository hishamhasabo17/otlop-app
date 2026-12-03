import 'dart:developer';
import 'package:dio/dio.dart';
import '../data/product_model.dart';
import 'api_client.dart';

class DataService {
  final Dio dio = ApiClient.dio;

  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await dio.get(
        '/Products',
      );

      final List data = response.data['data'];

      return data
          .map((item) => ProductModel.fromJson(item))
          .toList();
    } catch (e) {
      log('Products Error: $e');
      rethrow;
    }
  }

  Future<List> getCategories() async {
    try {
      final response = await dio.get(
        '/Products/categories',
      );

      return response.data;
    } catch (e) {
      log('Categories Error: $e');
      rethrow;
    }
  }

  Future<List> getBrands() async {
    try {
      final response = await dio.get(
        '/Products/brands',
      );

      return response.data;
    } catch (e) {
      log('Brands Error: $e');
      rethrow;
    }
  }
}