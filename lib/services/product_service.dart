import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';
import '../constants/app_constants.dart';


class ProductService {


static const String url =
AppConstants.productsUrl;



static Future<List<Product>> getProducts() async {



final response =
await http.get(Uri.parse(url));



if(response.statusCode == 200){


final data =
jsonDecode(response.body);



List productsJson =
data["products"];



return productsJson
.map((item)=>Product.fromJson(item))
.toList();


}


else{

throw Exception("Failed to load products");

}



}



}