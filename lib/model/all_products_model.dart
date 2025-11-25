//
// import 'dart:convert';
//
// AllProductModel allProductModelFromJson(String str) => AllProductModel.fromJson(json.decode(str));
//
// String allProductModelToJson(AllProductModel data) => json.encode(data.toJson());
//
// class AllProductModel {
//   bool success;
//   String message;
//   List<Product> data;
//
//   AllProductModel({
//     required this.success,
//     required this.message,
//     required this.data,
//   });
//
//   factory AllProductModel.fromJson(Map<String, dynamic> json) => AllProductModel(
//     success: json["success"],
//     message: json["message"],
//     data: List<Product>.from(json["data"].map((x) => Product.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "success": success,
//     "message": message,
//     "data": List<dynamic>.from(data.map((x) => x.toJson())),
//   };
// }
//
// class Product {
//   String id;
//   String title;
//   String description;
//   int price;
//   Owner owner;
//   Category category;
//   Category? subCategory;
//   Category? subSubCategory;
//   DateTime createdAt;
//   DateTime updatedAt;
//   int v;
//
//   Product({
//     required this.id,
//     required this.title,
//     required this.description,
//     required this.price,
//     required this.owner,
//     required this.category,
//      this.subCategory,
//      this.subSubCategory,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.v,
//   });
//
//   factory Product.fromJson(Map<String, dynamic> json) => Product(
//     id: json["_id"],
//     title: json["title"],
//     description: json["description"],
//     price: json["price"],
//     owner: Owner.fromJson(json["owner"]),
//     category: Category.fromJson(json["category"]),
//     subCategory: json["subCategory"] == null ? null : Category.fromJson(json["subCategory"]),
//     subSubCategory: json["subSubCategory"] == null ? null : Category.fromJson(json["subSubCategory"]),
//     createdAt: DateTime.parse(json["createdAt"]),
//     updatedAt: DateTime.parse(json["updatedAt"]),
//     v: json["__v"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "_id": id,
//     "title": title,
//     "description": description,
//     "price": price,
//     "owner": owner.toJson(),
//     "category": category.toJson(),
//     "subCategory": subCategory?.toJson(),
//     "subSubCategory": subSubCategory?.toJson(),
//     "createdAt": createdAt.toIso8601String(),
//     "updatedAt": updatedAt.toIso8601String(),
//     "__v": v,
//   };
// }
//
// class Category {
//   String id;
//   String name;
//
//   Category({
//     required this.id,
//     required this.name,
//   });
//
//   factory Category.fromJson(Map<String, dynamic> json) => Category(
//     id: json["_id"],
//     name: json["name"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "_id": id,
//     "name": name,
//   };
// }
//
// class Owner {
//   String id;
//   String username;
//   String email;
//
//   Owner({
//     required this.id,
//     required this.username,
//     required this.email,
//   });
//
//   factory Owner.fromJson(Map<String, dynamic> json) => Owner(
//     id: json["_id"],
//     username: json["username"],
//     email: json["email"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "_id": id,
//     "username": username,
//     "email": email,
//   };
// }





class AllProductModel {
  bool? success;
  String? message;
  List<Product>? data;

  AllProductModel({this.success, this.message, this.data});

  AllProductModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Product>[];
      json['data'].forEach((v) {
        data!.add(new Product.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Product {
  String? sId;
  String? title;
  String? description;
  int? price;
  Owner? owner;
  Category? category;
  Category? subCategory;
  Category? subSubCategory;
  String? createdAt;
  String? updatedAt;
  int? iV;

  Product(
      {this.sId,
        this.title,
        this.description,
        this.price,
        this.owner,
        this.category,
        this.subCategory,
        this.subSubCategory,
        this.createdAt,
        this.updatedAt,
        this.iV});

  Product.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    description = json['description'];
    price = json['price'];
    owner = json['owner'] != null ? new Owner.fromJson(json['owner']) : null;
    category = json['category'] != null
        ? new Category.fromJson(json['category'])
        : null;
    subCategory = json['subCategory'] != null
        ? new Category.fromJson(json['subCategory'])
        : null;
    subSubCategory = json['subSubCategory'] != null
        ? new Category.fromJson(json['subSubCategory'])
        : null;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['title'] = this.title;
    data['description'] = this.description;
    data['price'] = this.price;
    if (this.owner != null) {
      data['owner'] = this.owner!.toJson();
    }
    if (this.category != null) {
      data['category'] = this.category!.toJson();
    }
    if (this.subCategory != null) {
      data['subCategory'] = this.subCategory!.toJson();
    }
    if (this.subSubCategory != null) {
      data['subSubCategory'] = this.subSubCategory!.toJson();
    }
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['__v'] = this.iV;
    return data;
  }
}

class Owner {
  String? sId;
  String? username;
  String? email;

  Owner({this.sId, this.username, this.email});

  Owner.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    username = json['username'];
    email = json['email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['username'] = this.username;
    data['email'] = this.email;
    return data;
  }
}

class Category {
  String? sId;
  String? name;

  Category({this.sId, this.name});

  Category.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['name'] = this.name;
    return data;
  }
}
