import 'package:dummy_provider/view/user_data_view.dart';
import 'package:dummy_provider/view_model/posts_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PostCommentView extends StatefulWidget {
  const PostCommentView({super.key});

  @override
  State<PostCommentView> createState() => _PostCommentViewState();
}

class _PostCommentViewState extends State<PostCommentView> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_)async{
      await Future.delayed(const Duration(seconds: 3));
      await Provider.of<PostsProvider>(context, listen: false).fetchPostCommentData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Posts Comment Api List'),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
              onPressed: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> const UserDataView()));
              },
              icon: const Icon(Icons.navigate_next_outlined, size: 40,)
          )
        ],
      ),
        body: Padding(
          padding: const EdgeInsets.all(7.0),
          child: Consumer<PostsProvider>(
            builder: (context, comments, child) {
              if(comments.listComment == []){
                return const Center(child: CircularProgressIndicator());
              }
              if(comments.listComment.isEmpty){
                return const Center(child: Text('No Comment Found'),);
              }
              return ListView.builder(
              itemCount: comments.listComment.length,
              itemBuilder: (context, index){
                final postComment = comments.listComment[index];
                return Container(
                  margin: const EdgeInsets.all(5),
                  padding: const EdgeInsets.all(7.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(width: 2, color: Colors.black87)
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(postComment.id.toString(), style: const TextStyle(fontSize: 20),),
                      Text(postComment.name, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),),
                      Text(postComment.body),
                      Text(postComment.email),
                    ],
                  ),
                );
              }
              );
            },

          ),
        ),
    );
  }
}
