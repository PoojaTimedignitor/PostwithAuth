//
// import 'dart:convert';
//
// CategoryModel categoryModelFromJson(String str) => CategoryModel.fromJson(json.decode(str));
//
// String categoryModelToJson(CategoryModel data) => json.encode(data.toJson());
//
// class CategoryModel {
//   bool success;
//   String message;
//   List<Categories> data;
//
//   CategoryModel({
//     required this.success,
//     required this.message,
//     required this.data,
//   });
//
//   factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
//     success: json["success"],
//     message: json["message"],
//     data: List<Categories>.from(json["data"].map((x) => Categories.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "success": success,
//     "message": message,
//     "data": List<dynamic>.from(data.map((x) => x.toJson())),
//   };
// }
//
// class Categories {
//   String id;
//   String name;
//
//   Categories({
//     required this.id,
//     required this.name,
//   });
//
//   factory Categories.fromJson(Map<String, dynamic> json) => Categories(
//     id: json["_id"],
//     name: json["name"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "_id": id,
//     "name": name,
//   };
// }





class CategoryModel {
  bool? success;
  String? message;
  List<Categories>? data;

  CategoryModel({this.success, this.message, this.data});

  CategoryModel.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Categories>[];
      json['data'].forEach((v) {
        data!.add(new Categories.fromJson(v));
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

class Categories {
  String? sId;
  String? name;

  Categories({this.sId, this.name});

  Categories.fromJson(Map<String, dynamic> json) {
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
