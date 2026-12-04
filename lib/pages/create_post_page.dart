import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:network_request_2026/model/post_model.dart';
import 'package:network_request_2026/services/http_service.dart';

class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key,});

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {

  TextEditingController bodyCtrl = TextEditingController();
  TextEditingController titleCtrl = TextEditingController();
  TextEditingController idCtrl = TextEditingController();

  bool isLoading = false;
  bool isChange = false;

  void _createPost() {
    String title = titleCtrl.text.trim();
    String body = bodyCtrl.text.trim();
    String id = idCtrl.text.trim();
    if(title.isEmpty || body.isEmpty || id.isEmpty) {
      print("Malumotlar bo'sh");
      return;
    }
    Post post = Post(userId: 1, id: int.parse(id), title: title, body: body);

    isLoading = true;
    setState(() {

    });

    Network.POST(Network.API_CREATE,post.toJson()).then((value) {
      isLoading = false;
      isChange = true;
      setState(() {

      });
      Navigator.pop(context,isChange);
    },);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if(!didPop) {
          Navigator.pop(context,isChange);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text("#Create Post"),
        ),
        body: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: isLoading?
            CircularProgressIndicator()
                :Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Title",style: TextStyle(fontSize: 11,color: Colors.grey),),
                TextField(
                  controller: titleCtrl,
                  decoration: InputDecoration(
                      border: OutlineInputBorder()
                  ),
                ),
                SizedBox(height: 20,),
                Text("Body",style: TextStyle(fontSize: 11,color: Colors.grey),),
                TextField(
                  controller: bodyCtrl,
                  decoration: InputDecoration(
                      border: OutlineInputBorder()
                  ),
                ),
                Text("Id",style: TextStyle(fontSize: 11,color: Colors.grey),),
                TextField(
                  controller: idCtrl,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                      border: OutlineInputBorder()
                  ),
                ),
                SizedBox(height: 20,),
                MaterialButton(
                    onPressed: () {
                      _createPost();
                    },
                    minWidth: double.infinity,
                    color: Colors.blueAccent,
                    child: Text("Create",style: TextStyle(color: Colors.white),))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
