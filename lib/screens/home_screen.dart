import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/post_model.dart';
import 'add_post_screen.dart';
import 'edit_post_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final ApiService api = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("CRUD API Example")),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddPostScreen()),
          );
        },
      ),
      body: FutureBuilder<List<PostModel>>(
        future: api.getPosts(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final List<PostModel> posts = snapshot.data!;

          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final PostModel pst = posts[index];

              return ListTile(
                title: Text(pst.title),
                subtitle: Text(pst.body),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// Edit Button
                    IconButton(
                      icon: Icon(Icons.edit),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EditPostScreen(post: pst),
                          ),
                        );
                      },
                    ),

                    /// Delete Button
                    IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        final bool deleted = await api.deletePost(pst.id);
                        if (deleted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("Deleted")),
                          );
                        }
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
