import 'package:dummy_provider/view/product_by_id_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../view_model/posts_view_model.dart';

class AllProductView extends StatefulWidget {
  const AllProductView({super.key});

  @override
  State<AllProductView> createState() => _AllProductViewState();
}

class _AllProductViewState extends State<AllProductView> {


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp){
      Provider.of<PostsProvider>(context, listen: false).fetchProductData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('All Product'),
        backgroundColor: Colors.blue,
      ),

      body: Consumer<PostsProvider>(
        builder: (context, pro, child) {
          return pro.allProduct == null ? const Center(child: CircularProgressIndicator(),) : ListView.builder(
            itemCount: pro.allProduct?.data?.length,
              itemBuilder: (context, index) {
                 final product = pro.allProduct?.data?[index];
               final int? price  = product?.price;
                 return InkWell(
                     onTap: (){
                       Navigator.push(context, MaterialPageRoute(builder: (context)=> ProductByIdView(id: product?.sId ?? '',)));
                     },
                   child: Card(
                     color: Colors.white,
                     elevation: 4,
                     margin: const EdgeInsets.all(12),
                     child: Container(
                       padding: const EdgeInsets.all(12),
                       child: Column(
                         children: [
                           Text(product?.title ?? '', style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),),
                           Text(product?.description ?? ''),
                           const SizedBox(height: 10,),
                           Text("$price"),
                           const SizedBox(height: 10,),
                           Column(
                             crossAxisAlignment: CrossAxisAlignment.start,
                             children: [
                               Text(product?.category?.name ?? ''),
                               Text(product?.subCategory?.name ?? ''),
                               Text(product?.subSubCategory?.name ?? ''),
                             ],
                           ),
                           Card(
                             color: Colors.white,
                             elevation: 4,
                             margin: const EdgeInsets.all(12),
                             child: Container(
                               padding: const EdgeInsets.all(12),
                               child: Column(
                                 children: [
                                   Text(product?.owner?.username ?? ''),
                                   Text(product?.owner?.email ?? ''),
                                 ],
                               ),
                             ),
                           ),
                         ],
                       ),
                     ),
                   ),
                 );
              }
          );
        }
      )
    );
  }
}
