import 'dart:convert';

List<PostsCommentModel> postsCommentModelFromJson(String str) => List<PostsCommentModel>.from(json.decode(str).map((x) => PostsCommentModel.fromJson(x)));

String postsCommentModelToJson(List<PostsCommentModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class PostsCommentModel {
  int postId;
  int id;
  String name;
  String email;
  String body;

  PostsCommentModel({
    required this.postId,
    required this.id,
    required this.name,
    required this.email,
    required this.body,
  });

  factory PostsCommentModel.fromJson(Map<String, dynamic> json) => PostsCommentModel(
    postId: json["postId"],
    id: json["id"],
    name: json["name"],
    email: json["email"],
    body: json["body"],
  );

  Map<String, dynamic> toJson() => {
    "postId": postId,
    "id": id,
    "name": name,
    "email": email,
    "body": body,
  };
}
