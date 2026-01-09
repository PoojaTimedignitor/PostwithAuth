import 'package:dummy_provider/view/sub_category_selection_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../view_model/product_create_view_model.dart';

class CreateProductView extends StatefulWidget {
  final String categoryId;
  final String categoryName;
  const CreateProductView({required this.categoryId, required this.categoryName, super.key});

  @override
  State<CreateProductView> createState() => _CreateProductViewState();
}

class _CreateProductViewState extends State<CreateProductView> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_){
      final provider = Provider.of<ProductCreateProvider>(context, listen: false);
         provider.setCategory(widget.categoryId);
         provider.clearAllFields();
    });
  }


  void _openSubCategorySheet() {
    final provider = Provider.of<ProductCreateProvider>(context, listen: false);
    provider.fetchSubCategoryByIdData(widget.categoryId);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => const SubCategoryBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<ProductCreateProvider>(
        builder: (context, provider, child) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(width: 1, color: Colors.blue)
                    ),
                    child:  Text(widget.categoryName, style: const TextStyle(fontWeight: FontWeight.bold),),
                  ),

                  const SizedBox(height: 10,),

                  TextFormField(
                    controller: provider.titleController,
                    decoration: InputDecoration(
                        hintText: 'Enter Title',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        )
                    ),
                  ),
                  const SizedBox(height: 10,),
            
                  TextFormField(
                    controller: provider.descriptionController,
                    decoration: InputDecoration(
                        hintText: 'Enter Description',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        )
                    ),
                  ),
                  const SizedBox(height: 10,),
            
                  TextFormField(
                    controller: provider.priceController,
                    decoration: InputDecoration(
                        hintText: 'Enter Price',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                        )
                    ),
                  ),
                  const SizedBox(height: 10,),

                    Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                     border: Border.all(width: 2, color: Colors.black87)
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Select Sub-Categories', style: TextStyle(fontSize: 16, color: Colors.grey),),
                        InkWell(
                          onTap: _openSubCategorySheet,
                            child: const Icon(Icons.arrow_drop_down_circle_outlined)
                        ),
                      ],
                    ),
                  ),


                  const SizedBox(height: 10),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [

                        // SHOW SELECTED SUBCATEGORY CHIPS
                        ...provider.selectedSubCatIds.map((id) {
                          final item = provider.getSubById(id);
                          return Chip(
                            backgroundColor: Colors.orange.shade100,
                            label: Text(item?.name ?? "SubCat"),
                            deleteIcon: const Icon(Icons.close),
                            onDeleted: () {
                              provider.toggleSubCategory(id);
                            },
                          );
                        }),

                        // SHOW SELECTED SUBSUBCATEGORY CHIPS
                        ...provider.selectedSubSubCatIds.map((id) {
                          final item = provider.getSubSubById(id);
                          return Chip(
                            backgroundColor: Colors.blue.shade100,
                            label: Text(item?.name ?? "SubSubCat"),
                            deleteIcon: const Icon(Icons.close),
                            onDeleted: () {
                              provider.removeSubSubChip(id);
                            },
                          );
                        }),

                      ],
                    ),
                  ),



                  const SizedBox(height: 20,),
            
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white),
                      onPressed: provider.loading ? null : ()=> provider.fetchCreateProduct(context),
                      child: provider.loading ? const SizedBox(height: 15, width: 15,child: CircularProgressIndicator(),) : const Text('Create Product')
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
