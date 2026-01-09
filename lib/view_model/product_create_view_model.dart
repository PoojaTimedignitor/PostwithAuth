
import 'package:dummy_provider/services/api_services.dart';
import 'package:flutter/material.dart';
import '../model/subCategory_model.dart';
import '../model/subSubCategory_model.dart';
import '../view/show_all_items.dart';

class ProductCreateProvider extends ChangeNotifier{

  bool _loading = false;

  SubCategoryModel? _subCategory;
   SubSubCategoryModel? _subSubCategory;

  Map<String, List<SubSubCategory>> allSubSubCategories = {};


  List<String> _selectedSubCatIds = [];
  List<String> _selectedSubSubCatIds = [];

  String? _category;
  String? _expandedSubCategoryId;

  //String? _subCategory;
  //String? _subSubCategory;

  bool get loading => _loading;

  get category => _category;
  SubCategoryModel? get subCategory => _subCategory;
  SubSubCategoryModel? get subSubCategory => _subSubCategory;

  List<String> get selectedSubCatIds => _selectedSubCatIds;
  List<String> get selectedSubSubCatIds => _selectedSubSubCatIds;

  String? get expandedSubCategoryId => _expandedSubCategoryId;

  ApiServices api = ApiServices();

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  get titleController => _titleController;
  get descriptionController => _descriptionController;
  get priceController => _priceController;

  setLoading(bool value){
    _loading = value;
    notifyListeners();
  }

  void setCategory(String id) {
    _category = id;
    print('Categoryy IDd : $id');
    notifyListeners();
  }

  set subCategory(SubCategoryModel? value){
    _subCategory = value;
    notifyListeners();
  }

  set subSubCategory(SubSubCategoryModel? value){
    _subSubCategory = value;
    notifyListeners();
  }


  void clearAllFields() {
    titleController.clear();
    descriptionController.clear();
    priceController.clear();
    selectedSubCatIds.clear();
    selectedSubSubCatIds.clear();
    notifyListeners();
  }


  Future<void> fetchCreateProduct(BuildContext context)async{
    setLoading(true);
    notifyListeners();
    final result = await api.postCreateProduct(
        context,
        title : titleController.text.trim(),
        description : descriptionController.text.trim(),
      price: int.tryParse(priceController.text.trim()) ?? 0,
      category : category,
      subCategory: selectedSubCatIds.isNotEmpty
          ? [selectedSubCatIds.first]
          : [],

      subSubCategory: selectedSubSubCatIds.isNotEmpty
          ? [selectedSubSubCatIds.first]
          : [],
    );
    print('Create Product Responsee : $result');
    setLoading(false);
    notifyListeners();

    if(result['success'] == true){
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Product Create Successfully",
        style: TextStyle(color: Colors.green),), backgroundColor: Colors.white,));
      Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const ShowAllItemsView()));
      setLoading(false);
      notifyListeners();
      titleController.text.clear();
      descriptionController.text.clear();
      priceController.text.clear();
      selectedSubCatIds.clear();
      selectedSubSubCatIds.clear();
    }else{
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Product Create Failed",
        style: TextStyle(color: Colors.red),), backgroundColor: Colors.white,));
      setLoading(false);
      notifyListeners();
    }
  }



  Future<void> fetchSubCategoryByIdData(String categoryId)async{
    final subCat = await api.getSubCategory(categoryId);
    print('SubCategory Category By Id : $subCat');
    if(subCat != null){
      subCategory = subCat;
      notifyListeners();
    }else{
      subCategory = null;
      notifyListeners();
    }
  }



  Future<void> fetchSubSubCategoryByIdData(String subCategoryId)async{
    final subSubCat = await api.getSubSubCategory(subCategoryId);
    print('subsubcategories Category By Id : $subSubCat');
    if(subSubCat != null){
      //subSubCategory = subSubCat;
      allSubSubCategories[subCategoryId] = subSubCat.data!;
      notifyListeners();
    }else{
      subSubCategory = null;
     // allSubSubCategories[subCategoryId] = null;
      notifyListeners();
    }
  }



  void expandSubCategory(String id) {
    if (_expandedSubCategoryId == id) {
      _expandedSubCategoryId = null;
    } else {
      _expandedSubCategoryId = id;
    }
    notifyListeners();
  }

  void toggleSubCategory(String id) {
    if (_selectedSubCatIds.contains(id)) {
      _selectedSubCatIds.remove(id);
    } else {
      _selectedSubCatIds.add(id);
    }
    notifyListeners();
  }

  void toggleSubSubCategory(String id) {
    if (_selectedSubSubCatIds.contains(id)) {
      _selectedSubSubCatIds.remove(id);
    } else {
      _selectedSubSubCatIds.add(id);
    }
    notifyListeners();
  }


  SubCategory? getSubById(String id) {
    if (_subCategory == null) return null;
    try {
      return _subCategory!.data?.firstWhere((e) => e.sId == id);
    } catch (e) {
      return null;
    }
  }


  SubSubCategory? getSubSubById(String id) {
    for (var list in allSubSubCategories.values) {
      try {
        return list.firstWhere((e) => e.sId == id);
      } catch (_) {}
    }
    return null;
  }


  void removeSubSubChip(String id) {
    _selectedSubSubCatIds.remove(id);
    notifyListeners();
  }


}