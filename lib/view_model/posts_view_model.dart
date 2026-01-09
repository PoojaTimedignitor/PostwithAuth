
import 'package:dummy_provider/model/PostsCommentModel.dart';
import 'package:dummy_provider/model/posts_model.dart';
import 'package:dummy_provider/services/api_services.dart';
import 'package:flutter/cupertino.dart';
import '../model/all_products_model.dart';
import '../model/categories_model.dart';
import '../model/product_by_id_model.dart';

class PostsProvider with ChangeNotifier{

  bool _isLoading = false;
  List<PostsModel> _listPost = [];
  PostsModel? _postsModel;
  List<PostsCommentModel> _listComment = [];
  CategoryModel? _listCategory;
  AllProductModel? _allProduct;
  SingleProductIdModel? _idProduct;
  List<Map<String, dynamic>>? _userData;                                  /// USer Data

  final Map<String, List<String>> _selectedSubcategoryIds = {};
  final Map<String, List<String>> _selectedSubSubcategoryIds = {};

  ApiServices apiServices = ApiServices();

  bool get loading => _isLoading;
  List<PostsModel> get listPost => _listPost;
  PostsModel? get postModel => _postsModel;
  List<PostsCommentModel> get listComment => _listComment;
  List<Map<String, dynamic>>? get userData => _userData;

  CategoryModel? get listCategory => _listCategory;
  AllProductModel? get allProduct => _allProduct;
  SingleProductIdModel? get idProduct => _idProduct;

  Map<String, List<String>> get selectedSubcategoryIds => _selectedSubcategoryIds;
  Map<String, List<String>> get selectedSubSubcategoryIds => _selectedSubSubcategoryIds;

  setLoading(bool value){
    _isLoading = false;
    notifyListeners();
  }

  set listCategory(CategoryModel? value){
    _listCategory = value;
    notifyListeners();
  }

  set allProduct(AllProductModel? value){
    _allProduct = value;
    notifyListeners();
  }


  set idProduct(SingleProductIdModel? value){
    _idProduct = value;
    notifyListeners();
  }


  Future<void>fetchPostData()async{
    setLoading(true);
    notifyListeners();
    final result = await apiServices.getPosts();
    print('get Data response : $result');
    _listPost = result;
    setLoading(true);
    notifyListeners();
  }


  Future<void>fetchPostByIdData(String id)async{
    setLoading(true);
    notifyListeners();
    final result = await apiServices.getPostsById(id);
    print('Id Data response : $result');
    _postsModel = result;
    setLoading(true);
    notifyListeners();
  }


  Future<void> fetchPostCommentData()async{
    final comment = await apiServices.getPostComment();
    print('Comment Data response : $comment');
    _listComment = comment;
    notifyListeners();
  }


  Future<void> fetchUserData()async{
    final result = await apiServices.getUserData();
     _userData = result;
    print('Fetch USer Data response : $result');
    notifyListeners();
    return ;
  }


  Future<void> fetchCategoriesList()async{
    final category = await apiServices.getCategories();
    print('Category list : $category');
    if(category != null){
      listCategory = category;
      notifyListeners();
    }else{
      listCategory = null;
      notifyListeners();
    }
  }


  Future<void> fetchProductData()async{
    final product = await apiServices.getProduct();
    print('All Products : $product');
    if(product != null){
      allProduct = product;
      notifyListeners();
    }else{
      allProduct = null;
      notifyListeners();
    }
  }


  Future<void> fetchProductByIdData(String id)async{
    final productId = await apiServices.getProductById(id);
    print('Products By Id : $productId');
    if(productId != null){
      idProduct = productId;
      notifyListeners();
    }else{
      idProduct = null;
      notifyListeners();
    }
  }

}
