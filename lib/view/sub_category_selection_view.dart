
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_model/product_create_view_model.dart';

class SubCategoryBottomSheet extends StatelessWidget {
  const SubCategoryBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductCreateProvider>(
      builder: (context, provider, child) {
        final subCats = provider.subCategory?.data ?? [];
        if(subCats.isEmpty){
          return const Center(child: Text('No Sub-Categories Found'),);
        }
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.95,
          child: Column(
            children: [
              const SizedBox(height: 15),
              const Text(
                "Select Categories",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),

              Expanded(
                child: ListView.builder(
                  itemCount: subCats.length,
                  itemBuilder: (context, index) {
                    final sub = subCats[index];
                    final isExpanded = provider.expandedSubCategoryId == sub.sId;

                    final isSubCatSelected =
                    provider.selectedSubCatIds.contains(sub.sId);

                    return Column(
                      children: [
                        // SUBCATEGORY WITH CHECKBOX + EXPAND ICON
                        CheckboxListTile(
                          value: isSubCatSelected,
                          title: Text(sub.name.toString()),
                          onChanged: (v) {
                            provider.toggleSubCategory(sub.sId.toString());

                            /// Fetch SubSubCategory only when expanding
                            provider.expandSubCategory(sub.sId.toString());
                            provider.fetchSubSubCategoryByIdData(sub.sId.toString());
                          },
                          secondary: InkWell(
                            onTap: () {
                              provider.expandSubCategory(sub.sId.toString());
                              provider.fetchSubSubCategoryByIdData(sub.sId.toString());
                            },
                            child: Icon(
                              isExpanded
                                  ? Icons.keyboard_arrow_up
                                  : Icons.keyboard_arrow_down,
                            ),
                          ),
                        ),

                        // SUBSUB CATEGORY CHECKBOX LIST

                        if (isExpanded)
                          Padding(
                            padding: const EdgeInsets.only(left: 20),
                            child: Column(
                              children: (provider.allSubSubCategories[sub.sId] ?? [])
                                  .map(
                                    (subsub) => CheckboxListTile(
                                  value: provider.selectedSubSubCatIds.contains(subsub.sId),
                                  title: Text(subsub.name.toString()),
                                  onChanged: (val) {
                                    provider.toggleSubSubCategory(subsub.sId.toString());
                                  },
                                ),
                              ).toList(),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ),

              const SizedBox(height: 10),

              // DONE BUTTON
              Padding(
                padding: const EdgeInsets.all(15),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, foregroundColor: Colors.white),
                    child: const Text("Done"),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
