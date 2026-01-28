import 'package:http/http.dart' as http;
import 'package:my_hw_6/model/my_model.dart';
import 'dart:convert';

class Api {
  String link = "https://dummyjson.com/products";

  Future<List<ProductModel>> getProducts() async {
    var uri = Uri.parse(link);
    var response = await http.get(uri);

    var result = jsonDecode(response.body);

    List<ProductModel> list = [];

    for (var item in result["products"]) {
      list.add(ProductModel.fromJson(item));
    }

    return list;
  }
}
