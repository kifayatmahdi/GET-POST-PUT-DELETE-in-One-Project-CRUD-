import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';

class AddPostScreen extends StatelessWidget {
  AddPostScreen({super.key});
  final TextEditingController titleController = TextEditingController();
  final TextEditingController bodyController = TextEditingController();
  final TextEditingController idController = TextEditingController();
  late final int id = int.parse(idController.text);
  final ApiService api = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Post")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: idController,
              decoration: InputDecoration(labelText: "Id"),
            ),
            SizedBox(height: 12),
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: "Title"),
            ),
            SizedBox(height: 12),
            TextField(
              controller: bodyController,
              decoration: InputDecoration(labelText: "Body"),
              maxLines: 3,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Save"),
              onPressed: () async {
                final PostModel post = PostModel(
                  id: id,
                  title: titleController.text,
                  body: bodyController.text,
                );

                final created = await api.createPost(post);

                if (created) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(SnackBar(content: Text("Post Created")));
                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
