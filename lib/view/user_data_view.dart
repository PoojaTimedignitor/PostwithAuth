import 'package:dummy_provider/view_model/posts_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UserDataView extends StatelessWidget {
  const UserDataView({super.key});

  @override
  Widget build(BuildContext context) {
   WidgetsBinding.instance.addPostFrameCallback((_){
     Provider.of<PostsProvider>(context, listen: false).fetchUserData();
   });

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('User Api List'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Consumer<PostsProvider>(
          builder: (context, provider, child) {
            if(provider.userData == null){
              return const Center(child: CircularProgressIndicator(),);
            }
            if(provider.userData!.isEmpty){
              return const Center(child: Text('No USer Data Found'));
            }
            return ListView.builder(
                itemCount: provider.userData!.length,
                itemBuilder: (context, index){
                  final user = provider.userData![index];
                  return  Card(
                    elevation: 6,
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      child: ListTile(
                        leading: CircleAvatar(
                          radius: 20,
                          child: Text("${user['id'] ?? ''}",
                            style: const TextStyle(color: Colors.orange),),),
                        title: Text(user['name']),
                        subtitle: Column(
                          children: [
                            Text(user['username']),
                            Text(user['email']),
                             Text(user['phone']),
                             Text(user['website']),
                             Text(user['company']['name']),
                             Text(user['address']['street']),
                             Text(user['address']['city']),
                          ],
                        ),
                      ),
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
