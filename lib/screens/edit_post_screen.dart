import 'package:flutter/material.dart';
import '../models/post_model.dart';
import '../services/api_service.dart';

class EditPostScreen extends StatefulWidget {
  final PostModel post;

  const EditPostScreen({super.key, required this.post});

  @override
  _EditPostScreenState createState() => _EditPostScreenState();
}

class _EditPostScreenState extends State<EditPostScreen> {
  late TextEditingController titleController;
  late TextEditingController bodyController;
  final ApiService api = ApiService();

  @override
  void initState() {
    titleController = TextEditingController(text: widget.post.title);
    bodyController = TextEditingController(text: widget.post.body);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit Post")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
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
              child: Text("Update"),
              onPressed: () async {
                final PostModel updatedPost = PostModel(
                  id: widget.post.id,
                  title: titleController.text,
                  body: bodyController.text,
                );

                final bool updated = await api.updatePost(updatedPost);

                if (updated) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Post Updated")),
                  );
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
