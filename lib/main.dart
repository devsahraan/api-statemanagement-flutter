import 'package:api_test_statemanagement/controller/Product_controller.dart';
import 'package:api_test_statemanagement/controller/counter.dart';
import 'package:api_test_statemanagement/controller/post_controller.dart';
import 'package:api_test_statemanagement/controller/theme_controller.dart';
import 'package:api_test_statemanagement/view/post_wit_model_view.dart';
import 'package:api_test_statemanagement/view/product_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (_) => CounterController()),
      ChangeNotifierProvider(create: (_) => PostController()),
      ChangeNotifierProvider(create: (_) => ThemeController()),
      ChangeNotifierProvider(create: (context) => ProductController(),)
    ],child: MyApp(),)
    
    
    
    
    );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeController>(
      builder: (context, value, child) =>  MaterialApp(
        theme: value.theme,
        home: PostModelView()
      ),
    );
  }
}