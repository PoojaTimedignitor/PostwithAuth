import 'package:dummy_provider/view/post_comment_view.dart';
import 'package:dummy_provider/view_model/posts_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home_view.dart';

class PostsByIdDetail extends StatefulWidget {
  final String id;
  const PostsByIdDetail({super.key, required this.id});

  @override
  State<PostsByIdDetail> createState() => _PostsByIdDetailState();
}

class _PostsByIdDetailState extends State<PostsByIdDetail> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp){
      Provider.of<PostsProvider>(context, listen: false).fetchPostByIdData(widget.id);
    });
  }


  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PostsProvider>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Posts Api By Id'),
        backgroundColor: Colors.blue,
        leading: InkWell(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> const HomeView()));
                  },
            child: const Icon(Icons.arrow_back_ios_new, size: 25,)
        ),
        actions: [
          InkWell(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> const PostCommentView()));
              },
              child: const Icon(Icons.navigate_next_outlined, size: 40,)
          ),
        ],
      ),
      body: provider.postModel == null
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(provider.postModel!.id.toString(), style: const TextStyle(fontSize: 30),),
            Text(provider.postModel!.title,
                style: const TextStyle(fontSize: 22)),
            const SizedBox(height: 10),
            Text(provider.postModel!.body),
          ],
        ),
      ),
    );
  }
}
