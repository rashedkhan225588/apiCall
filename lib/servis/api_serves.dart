import 'dart:convert';
import 'package:api/models/model.dart';
import 'package:http/http.dart' as http;

class ProductApi {


  static Future<List<PostModel>> fetchProducts() async {

    String baseUrl = 'https://fakestoreapi.com/products';
    final respon = await http.get(Uri.parse(baseUrl));

    if (respon.statusCode == 200) {

      final List data = jsonDecode(respon.body);
      return data.map((postJson) => PostModel.fromJson(postJson)).toList();

    } else {

      throw Exception('Failed to load products');
    }
  }



  }






