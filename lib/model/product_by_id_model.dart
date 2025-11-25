class SingleProductIdModel {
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

  SingleProductIdModel(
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

  SingleProductIdModel.fromJson(Map<String, dynamic> json) {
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
