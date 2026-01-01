// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:statemanagemantapp/controller/post_controller.dart';

// class PostView extends StatelessWidget {
//  const  PostView({super.key});

 

//   @override
//   Widget build(BuildContext context) {

//     final postController=Provider.of<PostController>(context,listen: false);
//         return Scaffold(
//       appBar: AppBar(title: Text('Post'),),
//       body: Consumer<PostController>(builder: (context, value, child) => 
//       value.postData.isEmpty? Center(child: Text('No post'),)  : ListView.builder(
//         itemCount: value.postData.length,
//         itemBuilder: (context, index) => ListTile(title: Text(value.postData[index]['title']),
//       subtitle: Text('post des'),
//       trailing: SizedBox(width: 100,child:Row(children: [
//         IconButton(icon: Icon(Icons.edit), onPressed: () {}),
//         IconButton(icon: Icon(Icons.delete), onPressed: () {
//           postController.deleteData(index);
//         }),
//       ],),),
    
//       ),
      
//       ),
      
      
//       ),

//       floatingActionButton: FloatingActionButton(onPressed: (){
//        addData(context, postController);

//       },child: Text('add data'),),
//     );
//   }
//   void addData(context,PostController postController){
//      showDialog(context: context, builder:(context) => AlertDialog(
//       title: Text('Add Data'),
//       content: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//         TextField(
//           controller: postController.title,
//           decoration: InputDecoration(
//             hintText: 'title'
//           ),
//         ),
//         TextField(
//            controller: postController.des,
//           decoration: InputDecoration(
//             hintText: 'Desc'
//           ),
//         ),
//       ],),
//       actions: [
//         TextButton(onPressed: (){
//           Navigator.pop(context);
//         }, child: Text('Cancel')),
//         TextButton(onPressed: (){
//           postController.addPost(context);

//         }, child: Text('add data')),
//       ],

//      ), );
//   }
// }