import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../view_model/posts_view_model.dart';

class ProductByIdView extends StatefulWidget {
  final String id;
  const ProductByIdView({required this.id, super.key});

  @override
  State<ProductByIdView> createState() => _ProductByIdViewState();
}

class _ProductByIdViewState extends State<ProductByIdView> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp){
      Provider.of<PostsProvider>(context, listen: false).fetchProductByIdData(widget.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<PostsProvider>(context);
    final int? price  = provider.idProduct?.price;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Product By Id'),
        backgroundColor: Colors.blue,
      ),
      body: provider.allProduct == null
          ? const Center(child: CircularProgressIndicator(),)
          : Card(
        color: Colors.white,
        elevation: 4,
        margin: const EdgeInsets.all(12),
        child: Container(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(provider.idProduct?.title ?? '', style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold),),
              Text(provider.idProduct?.description ?? ''),
              const SizedBox(height: 10,),
              Text("$price"),
              const SizedBox(height: 10,),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(provider.idProduct?.category?.name ?? ''),
                  Text(provider.idProduct?.subCategory?.name ?? ''),
                  Text(provider.idProduct?.subSubCategory?.name ?? ''),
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
                      Text(provider.idProduct?.owner?.username ?? ''),
                      Text(provider.idProduct?.owner?.email ?? ''),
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
}
