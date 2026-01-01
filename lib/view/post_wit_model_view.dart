import 'package:api_test_statemanagement/controller/post_controller.dart';
import 'package:api_test_statemanagement/controller/theme_controller.dart';
import 'package:api_test_statemanagement/res/theme/ligth_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PostModelView extends StatelessWidget {
 const  PostModelView({super.key});

 

  @override
  Widget build(BuildContext context) {

    final postController=Provider.of<PostController>(context,listen: false);
    final themeController=Provider.of<ThemeController>(context,listen: false);
    print("Widget Build");
        return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: Text('Post',style: Theme.of(context).textTheme.bodyLarge,),
        actions: [
         Consumer<ThemeController>(builder: (context, value, child) => 
          TextButton(onPressed: (){
    print("Theme Build");

           themeController.settheme();
          }, child: Text(value.theme==lightTheme? 'dark theme':'ligth theme',style: Theme.of(context).textTheme.bodyMedium,)),)
        ],
        ),
      body: Consumer<PostController>(builder: (context, value, child) => 
      value.postData.isEmpty? Center(child: Text('No post'),)  : Padding(
        padding: const EdgeInsets.symmetric(vertical: 6,horizontal: 12),
        child: ListView.builder(
          itemCount: value.postData.length,
          itemBuilder: (context, index) => 
          Card(
            elevation: 10,
            shadowColor: Theme.of(context).shadowColor,
            child: ListTile(title: Text(value.postData[index].title),
                  subtitle: Text(value.postData[index].des),
                  trailing: SizedBox(width: 100,child:Row(children: [
            IconButton(icon: Icon(Icons.edit), onPressed: () {}),
            IconButton(icon: Icon(Icons.delete), onPressed: () {
              postController.deleteData(index);
            }),
                  ],),),
                
                  ),
          ),
        
        ),
      ),
      
      
      ),

      floatingActionButton: FloatingActionButton(onPressed: (){
       addData(context, postController);

      },child: Text('add data'),),
    );
  }
  void addData(context,PostController postController){
     showDialog(context: context, builder:(context) => AlertDialog(
      backgroundColor: Theme.of(context).colorScheme.primary,
      title: Text('Add Data'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
        TextField(
          controller: postController.title,
          decoration: InputDecoration(
            hintText: 'title'
          ),
        ),
        TextField(
           controller: postController.des,
          decoration: InputDecoration(
            hintText: 'Desc'
          ),
        ),
      ],),
      actions: [
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text('Cancel')),
        TextButton(onPressed: (){
          postController.addPost(context);

        }, child: Text('add data',style: Theme.of(context).textTheme.bodyMedium,)),
      ],

     ), );
  }
}