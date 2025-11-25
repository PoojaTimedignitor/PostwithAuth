import 'package:dummy_provider/view/home_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../view_model/posts_view_model.dart';
import 'create_product_view.dart';

class CategoriesView extends StatefulWidget {
  const CategoriesView({super.key});

  @override
  State<CategoriesView> createState() => _CategoriesViewState();
}

class _CategoriesViewState extends State<CategoriesView> {


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp){
      Provider.of<PostsProvider>(context, listen: false).fetchCategoriesList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('All Categories'),
        backgroundColor: Colors.blue,
        actions: [
          InkWell(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> const HomeView()));
              },
              child: const Icon(Icons.navigate_next_outlined, size: 40,)
          ),
        ],
      ),
       body: Consumer<PostsProvider>(
           builder: (context, value, child) {
             return value.listCategory == null ? const Center(child: CircularProgressIndicator(),) : ListView.builder(
                 shrinkWrap: true,
                 itemCount: value.listCategory?.data?.length,
                 itemBuilder: (context, index) {
                   final cat = value.listCategory?.data?[index];
                   return InkWell(
                     onTap: (){
                       Navigator.of(context).push(MaterialPageRoute(builder: (context)=>  CreateProductView(
                         categoryId: cat?.sId ?? '',
                         categoryName: cat?.name ?? '',
                       )));
                     },
                     child: Container(
                       height: 40,
                       width: 100,
                       padding: const EdgeInsets.all(5),
                       margin: const EdgeInsets.all(5),
                       decoration: BoxDecoration(
                           color: Colors.blue.withOpacity(0.4),
                           borderRadius: BorderRadius.circular(10),
                           border: Border.all(width: 1, color: Colors.orange)
                       ),
                       child: Column(
                             children: [
                           Text(cat?.name ?? '' )
                         ],
                       ),
                     ),
                   );
                 }
             );
           }
       ),

    );
  }
}
