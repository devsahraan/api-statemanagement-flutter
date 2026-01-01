import 'package:api_test_statemanagement/controller/Product_controller.dart';
import 'package:api_test_statemanagement/view/product_detial_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductView extends StatelessWidget {
  const ProductView({super.key});

  @override
  Widget build(BuildContext context) {
    final posductController=Provider.of<ProductController>(context,listen: false);
    return Scaffold(
      appBar: AppBar(title: Text('product view'),),
      body: Consumer<ProductController>(builder:(context, value, child) =>value.productData.isEmpty ? Center(child: CircularProgressIndicator(),): 
      ListView.builder(
        itemCount: value.productData.length,
        itemBuilder: (context, index) => 
        GestureDetector(
          onTap: (){
            Navigator.push(context, MaterialPageRoute(builder: (context) =>ProductDetialView(productModel:value.productData[index] ),));
          },
          child: Card(
            color: const Color.fromARGB(255, 222, 222, 222),
            child: Column(
            children: [
              Image.network(value.productData[index].image,height: 200,),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(value.productData[index].title,maxLines: 1,style: TextStyle(color: Colors.black),),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(value.productData[index].description,maxLines: 1,style: TextStyle(color: Colors.black,fontSize: 12),),
              ),
            ],
          ),),
        )
        )
       ),
    );
  }
}