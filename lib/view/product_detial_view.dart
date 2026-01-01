import 'package:api_test_statemanagement/model/product_model.dart';
import 'package:flutter/material.dart';

class ProductDetialView extends StatelessWidget {
  final ProductModel productModel;
  const ProductDetialView({super.key,required this.productModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Card(
          color: const Color.fromARGB(255, 222, 222, 222),
          child: Column(
          children: [
            Image.network(productModel.image,height: 200,),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(productModel.title,maxLines: 1,style: TextStyle(color: Colors.black),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(productModel.description,maxLines: 1,style: TextStyle(color: Colors.black,fontSize: 12),),
            ),
          ],
        ),) 
      ,
    );
  }
}