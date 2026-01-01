import 'dart:convert';


import 'package:api_test_statemanagement/model/product_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;


class ProductController extends ChangeNotifier{
List<ProductModel> productData=[];

ProductController(){
  getData();
}


void getData()async{
  var request = http.Request('GET', Uri.parse('https://fakestoreapi.com/products'));


http.StreamedResponse response = await request.send();

if (response.statusCode == 200) {
  List data=[];
  data=json.decode(await response.stream.bytesToString());
  print(data);
  productData=[];
  data.forEach((val)=>productData.add(ProductModel(id: val['id'], title: val['title'], description: val['description'], price: val['price'],image: val['image'])));
  notifyListeners();
}
else {
  print(response.reasonPhrase);
}

}
}