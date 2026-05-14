import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:itemlist/model/modelfood.dart';

class Apirepo {
  Future<List<food>> fetchapi() async{
var response = await http.get(Uri.parse('https://dummyjson.com/products/category/groceries'));
var data = json.decode(response.body);
final List list = data['products'];
// print(data);
return list.map((e) => food.fromJson(e)).toList();
  }
}