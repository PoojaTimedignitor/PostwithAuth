import 'package:dummy_provider/view/categoris_view.dart';
import 'package:dummy_provider/view/posts_by_id_detail_view.dart';
import 'package:dummy_provider/view_model/auth/profile_provider.dart';
import 'package:dummy_provider/view_model/posts_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp){
      Provider.of<PostsProvider>(context, listen: false).fetchPostData();
      Provider.of<ProfileProvider>(context, listen: false).fetchProfileData(context);
      Provider.of<PostsProvider>(context, listen: false).fetchCategoriesList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final profile = Provider.of<ProfileProvider>(context);
    return  Scaffold(
      appBar: AppBar(
        //automaticallyImplyLeading: false,
        leading: InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> const CategoriesView()));
            },
            child: const Icon(Icons.arrow_back_ios_new, size: 25,)
        ),
        //leading: const Icon(Icons.menu),
        centerTitle: true,
        title: const Text('Posts  Api List'),
        backgroundColor: Colors.blue,
      ),
      drawer: Drawer(
        backgroundColor: Colors.blue,
        child: profile.isLoading
            ? const Center(child: CircularProgressIndicator())
            : profile.profile == null
            ? const Center(child: Text('No Profile Found'))
            : Column(
           children: [
             Text(profile.profile!.name.toString()),
             Text(profile.profile!.email.toString()),
             Text(profile.profile!.username.toString()),
             Text(profile.profile!.createdAt.toString()),
           ],
        ),
      ),
      body: Consumer<PostsProvider>(
        builder: (context, value, child){
        return ListView.builder(
          itemCount: value.listPost.length,
          itemBuilder: (context, index){
            final post = value.listPost[index];
            return ListTile(
               title: Text(post.title.toString()),
              subtitle: Text(post.body.toString(),),
              leading: CircleAvatar(
                child: Text(post.id.toString()),
              ),
              trailing: InkWell(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context) => PostsByIdDetail(id: post.id.toString())));
                  },
                  child: const Icon(Icons.navigate_next_outlined, size: 40,)
              ),
            );
          },

        );
       }
      ),
    );
  }
}
