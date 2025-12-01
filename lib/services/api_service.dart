import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post_model.dart';

class ApiService {
  final String baseUrl = "https://jsonplaceholder.typicode.com/posts";

  /// GET ALL POSTS
  Future<List<PostModel>> getPosts() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((e) => PostModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch posts");
    }
  }

  /// POST CREATE NEW POST
  Future<bool> createPost(PostModel pst) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(pst.toJsn()),
    );

    return response.statusCode == 201;
  }

  /// PUT UPDATE EXISTING POST
  Future<bool> updatePost(PostModel post) async {
    final response = await http.put(
      Uri.parse("$baseUrl/${post.id}"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(post.toJsn()),
    );

    return response.statusCode == 200;
  }

  /// DELETE POST
  Future<bool> deletePost(int id) async {
    final response = await http.delete(Uri.parse("$baseUrl/$id"));
    return response.statusCode == 200;
  }
}
