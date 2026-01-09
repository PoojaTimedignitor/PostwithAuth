import 'package:dummy_provider/view/auth/login_view.dart';
import 'package:dummy_provider/view_model/auth/token_store_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../view_model/auth/profile_provider.dart';
import 'all_product_view.dart';
import 'create_product_view.dart';
import 'categoris_view.dart';

class ShowAllItemsView extends StatefulWidget {
  const ShowAllItemsView({super.key});

  @override
  State<ShowAllItemsView> createState() => _ShowAllItemsViewState();
}

class _ShowAllItemsViewState extends State<ShowAllItemsView> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      Provider.of<ProfileProvider>(context, listen: false).fetchProfileData(context);
    });
  }

  void showLogoutDialog()async{
    return showDialog(
        context: context,
        builder: (context){
          return AlertDialog(
            title: const Text('Logout'),
            content: const Text('Are you sure want to logout ?'),
            actions: [
              TextButton(onPressed: (){ Navigator.pop(context);}, child: const Text('Cancel')),
              TextButton(onPressed: ()async{
                final tokenStore = TokenStoreProvider();
                print('Remove token logout successfully : $tokenStore');
                await tokenStore.clearToken();
                Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (_) => const LoginView()), (route) => false);
                }, child: const Text('Yes'))
            ],
          );
        }
    );
  }

  @override
  Widget build(BuildContext context) {
    final profile = Provider.of<ProfileProvider>(context);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('All Field'),
        backgroundColor: Colors.blue,
        actions:  [
          InkWell(
            onTap: showLogoutDialog,
            // onTap: ()async{
            //   final token = Provider.of<TokenStoreProvider>(context, listen: false);
            //  await token.clearToken();
            //   if(token.token == null || token.token!.isEmpty){
            //     Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => const LoginView()),
            //         (route) => false
            //     );
            //   }
            // },
              child: const Icon(Icons.logout)
          ),
          const SizedBox(width: 10,)
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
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

          ],
        ) ,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> const CategoriesView()));
            },
            child: Container(
              height: 50,
             // width: 300,
              padding: const EdgeInsets.all(5),
              margin: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(width: 1, color: Colors.orange)
              ),
              child: const Text('Get All Categories'),
            ),
          ),

          InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> const AllProductView()));
            },
            child: Container(
              height: 50,
             // width: 300,
              padding: const EdgeInsets.all(5),
              margin: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(width: 1, color: Colors.orange)
              ),
              child: const Text('Get All Product'),
            ),
          ),
          InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=> const CategoriesView()));
            },
            child: Container(
              height: 50,
              //width: 300,
              padding: const EdgeInsets.all(5),
              margin: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(width: 1, color: Colors.orange)
              ),
              child: const Text('Create Product'),
            ),
          ),
        ],
      ),
    );
  }

}
