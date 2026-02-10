import 'dart:convert';

import 'package:dummy_provider/model/PostsCommentModel.dart';
import 'package:dummy_provider/model/posts_model.dart';
import 'package:dummy_provider/model/profile_model.dart';
import 'package:dummy_provider/view/auth/login_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import '../model/all_products_model.dart';
import '../model/categories_model.dart';
import '../model/product_by_id_model.dart';
import '../model/subCategory_model.dart';
import '../model/subSubCategory_model.dart';
import '../view_model/auth/token_store_provider.dart';
import 'firebase_auth_service.dart';

class ApiServices {

  static const String baseUrl = 'https://flutter-developer-hiring.onrender.com/api/';

  final firebase = FirebaseAuthService();


  Future<List<PostsModel>> getPosts() async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    print('Api get response Successful : $url');
    try {
      final response = await http.get(
          url,
        headers: {
          'Accept': 'application/json',
        },
      );
      if (response.statusCode == 200) {
        final List<dynamic> json = jsonDecode(response.body);                    // as List
        final posts = json.map((e) {
          return PostsModel(
              userId: e['userId'],
              id: e['id'],
              title: e['title'],
              body: e['body']);
        }).toList();
        print('Api Response Successfull : ${response.statusCode}');
        print('Api Response Successfulll : $json');
        print('Api Response Successful : $posts');
        return posts;
      } else {
        print('Error : ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Exception : $e');
      return [];
    }
  }


  Future<PostsModel?> getPostsById(String id) async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts/$id');
    print('Api getPostsById Successful : $url');
    try {
      final response = await http.get(
          url,
        headers: {
          'Accept': 'application/json',
        },
      );
      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final posts = PostsModel(
                userId: json['userId'],
                id: json['id'],
                title: json['title'],
                body: json['body']);
        print('Api getPostsById Successfull : ${response.statusCode}');
        print('Api getPostsById Successfulll : $json');
        print('Api getPostsById Successful : $posts');
        return posts;
      } else {
        print(' getPostsById Error : ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Exception getPostsById : $e');
      return null;
    }
  }


  Future<List<PostsCommentModel>> getPostComment()async{
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts/1/comments');
    print('Api getPostComment Successful : $url');
    try{
        final response = await http.get(
            url,
          headers: {
            'Content-Type' : 'application/json'
          },
        );
        final List<dynamic> json = jsonDecode(response.body);
        if(response.statusCode == 200){
          print('get Response getPostComment : ${response.body}');
          print('get Status code getPostComment : ${response.statusCode}');
         //  return postsCommentModelFromJson(response.body);
          return json.map((e) => PostsCommentModel.fromJson(e)).toList();
        }else{
          print('Error getPostComment : ${response.statusCode}');
          return [];
        }
    }catch(e){
      print('Exception getPostComment : $e');
      return [];
    }
  }


  Future<List<Map<String, dynamic>>?> getUserData()async{
    final url = Uri.parse('https://jsonplaceholder.typicode.com/users');
    print('Api USer Data : $url');
    try{
      final res = await http.get(
          url,
        headers: {
          'Content-Type' : 'application/json'
        },
      );
      final List<dynamic> json = jsonDecode(res.body);
      if(res.statusCode == 200){
        print('USer Data response : $json');
        return json.map((e) => e as Map<String, dynamic>).toList();

      }else{
        print('Error fetch USer Data : ${res.statusCode}');
        return null;
      }
    }catch(e){
      print('Exception Error : $e');
      return null;
    }
  }


  Future<bool> postRegister({required String email, required String password, required String name, required String username})async{
    /// firebase authentication 10-2-26
  //  await firebase.register(email: email, password: password);
    final url = Uri.parse('${baseUrl}auth/register');
    print('Register api response url : $url');
    final Map<String, dynamic> data = {
      "name" : name,
      "username" : username,
      "email" : email,
      "password" : password
    };
    try{
      final response = await http.post(
        url,
        body: jsonEncode(data),
        headers: {
          "Content-Type": "application/json"
        },
      );
      final json = jsonDecode(response.body);
      print("Register response: $json");
      if((response.statusCode == 200 || response.statusCode == 201) && json["success"] == true){
        print("Register API successful: ${response.statusCode}");
        return true;
      }else{
        print("Register API Error: ${response.statusCode}");
        return false;
      }
    }catch(e){
      print("Register API Error Exception: $e");
      return false;
    }
  }


  Future<Map<String, dynamic>> postLogin({required String username, required String password})async{
  // Future<bool> postLogin({required String username, required String password})async{
    /// firebase authentication 10-2-26
   // await firebase.login(username: username, password: password);
    final firebaseToken = await firebase.getIdToken();
    final url = Uri.parse('${baseUrl}auth/login');

    print('Login Successful response : $url');

    Map<String, dynamic> payload = {
        "username" : username,
        "password" : password
      };

      try{
         final res = await http.post(
           url,
           body: jsonEncode(payload),
           headers: {
             "Content-Type" : "application/json",
           //  "Authorization": "Bearer $firebaseToken",
           }
         );

         final json = jsonDecode(res.body);

         if(res.statusCode == 200 && json['success'] == true){
            print('Login Successful response : $json');
            print('Login  response statusCode : ${res.statusCode}');

            return {
              "success" : true,
              "token" : json['token'],
              "message" : json['message']
            };
            // return true;
         }else{
           print('Login Failed statusCode : ${res.statusCode}');
           return {
              "success" : false,
              "message" : json['message'] ?? 'Failed to login'
           };
         }
      }catch(e){
         print('Exception Error : $e');
         return {
          "success" : false,
         };
      }
  }


  Future<ProfileModel?> getProfile(BuildContext context)async{
    final url = Uri.parse('${baseUrl}auth/profile');

    final provider = Provider.of<TokenStoreProvider>(context, listen: false);
    String? token =  await provider.getToken();
    if(token == null){
      print('Token is Null');
      return null;
    }

    print('Profile Url : $url');

    try{
        final res = await http.get(
            url,
            headers: {
              "Authorization" : "Bearer $token",
              "Accept" : "application/json"
            }
        );

        if (res.statusCode == 403) {
          debugPrint("Tokennn - Token expired");
          return Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (context) => const LoginView(),
            ),
                (route) => false,
          );
        }
        final json = jsonDecode(res.body);
        print('Profile Response Result : $json');
        if(res.statusCode == 200){
           return ProfileModel.fromJson(json);
        }
    }catch(e){
      print('Exception Error : $e');
      return null;
    }
  }


  Future<CategoryModel?> getCategories()async{
    final url = Uri.parse('${baseUrl}categories/categories');
    try{
      final response = await http.get(url);
      final data = jsonDecode(response.body);
      if(response.statusCode == 200){
        print('Response Categories : $json');
        print('Response Categories statusCode : ${response.statusCode}');
         return CategoryModel.fromJson(data);
      }else{
        print('Errorr Categories statusCode : ${response.statusCode}');
        return null;
      }
    }catch(e){
      Exception('Exception : $e');
      return null;
    }
  }


  Future<AllProductModel?> getProduct()async{
    final url = Uri.parse('${baseUrl}products/');
    try{
      final response = await http.get(url);
      final data = jsonDecode(response.body);
      if(response.statusCode == 200){
        print('Response AllProductModel : $json');
        print('Response AllProductModel statusCode : ${response.statusCode}');
        return AllProductModel.fromJson(data);
      }else{
        print('Errorr AllProductModel statusCode : ${response.statusCode}');
        return null;
      }
    }catch(e){
      Exception('Exception AllProductModel: $e');
      return null;
    }
  }


  Future<SingleProductIdModel?> getProductById(String id)async{
    final url = Uri.parse('${baseUrl}products/product/$id');
    try{
      final response = await http.get(url);
      final data = jsonDecode(response.body);
      if(response.statusCode == 200){
        print('Response getProductById : $json');
        print('Response getProductById statusCode : ${response.statusCode}');
        return SingleProductIdModel.fromJson(data);
      }else{
        print('Errorr getProductById statusCode : ${response.statusCode}');
        return null;
      }
    }catch(e){
      Exception('Exception getProductById: $e');
      return null;
    }
  }


  Future<Map<String, dynamic>> postCreateProduct(
      BuildContext context,
      {
        required String title,
        required String description,
        required int price,
        required String category,
        required List<String> subCategory,
        required List<String> subSubCategory,
        // required String subCategory,
        // required String subSubCategory,
      }
      )async{

    final url = Uri.parse('${baseUrl}products');

    final provider = Provider.of<TokenStoreProvider>(context, listen: false);
    String? token =  await provider.getToken();
    if(token == null){
      print('Token is Null');
      return {
        "message" : "Authorization header missing",
      };
    }

    var payload = {
      "title" : title,
      "description" : description,
      "price" : price,
      "category" : category,
      "subCategory" : subCategory,
      "subSubCategory" : subSubCategory
    };

    try{
      final response = await http.post(
          url,
        headers: {
            "Authorization" : "Bearer $token",
          "Content-Type": "application/json",
          "Accept" : "application/json"
        },
        body: jsonEncode(payload)
      ).timeout(const Duration(seconds: 10));
      final data = jsonDecode(response.body);
      if(response.statusCode == 200 || response.statusCode == 201){
        print('Product : $data');
         return {
            'success' : true,
            'message' : data['message'] ?? "Product created successfully",
            'product' : data['product'],
            'data' : data
         };
      }else{
        return {
          'success' : false,
          'message' : data['message'] ?? "Product created Failed",
          'product' : data['product'],
          'data' : data
        };
      }
    }catch(e){
           return {
             'success' : true,
             'message' : "Exception : $e",
           };
    }

  }


  Future<SubCategoryModel?> getSubCategory(String categoryId)async{
    final url = Uri.parse('${baseUrl}categories/subcategories/$categoryId');

    try{
      final res = await http.get(url);
      if(res.statusCode == 200){
        final json = jsonDecode(res.body);
        print('SubCategoryModel  response : $json');
        return SubCategoryModel.fromJson(json);
      }else{
        print('SubCategoryModel Errorr : $json');
        return null;
      }
    }catch(e){
      print(' Exception SubCategoryModel : $e');
      return null;
    }

  }



  Future<SubSubCategoryModel?> getSubSubCategory(String subCategoryId)async{
    final url = Uri.parse('${baseUrl}categories/subsubcategories/$subCategoryId');

    try{
      final res = await http.get(url);
      if(res.statusCode == 200){
        final json = jsonDecode(res.body);
        print('subsubcategories  response : $json');
        return SubSubCategoryModel.fromJson(json);
      }else{
        print('subsubcategories Errorr : $json');
        return null;
      }
    }catch(e){
      print(' Exception subsubcategories : $e');
      return null;
    }

  }


}




