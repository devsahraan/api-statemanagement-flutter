

import 'package:api_test_statemanagement/model/post_model.dart';
import 'package:api_test_statemanagement/utils/utils.dart';
import 'package:flutter/material.dart';

class PostController extends ChangeNotifier{

final TextEditingController title=TextEditingController();
 final TextEditingController des=TextEditingController();
//data

List<PostModel> postData=[];



void addPost(context) {

  if(title.text.isNotEmpty && des.text.isNotEmpty) {
//add
// final data={'title':title.text,'des':des.text};
final data=PostModel(title: title.text, des: des.text);
postData.add(data);
print(postData);
title.text='';
des.text='';
Utils().showMessage('added');
Navigator.pop(context);
  }else{
    Utils().showErrorMessage('Please enter all data');
  }
  notifyListeners();
}




//update


void updatePost(context,index) {

  if(title.text.isNotEmpty && des.text.isNotEmpty) {
//add
// final data={'title':title.text,'des':des.text};
final data=PostModel(title: title.text, des: des.text);
postData[index]=data;
print(postData);
title.text='';
des.text='';
Utils().showMessage('added');
Navigator.pop(context);
  }else{
    Utils().showErrorMessage('Please enter all data');
  }
  notifyListeners();
}






//delete
void deleteData(index){
  postData.removeAt(index);

  notifyListeners();

}


}