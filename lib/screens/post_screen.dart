import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PostsScreen extends StatefulWidget {
  const PostsScreen({super.key});

  @override
  State<PostsScreen> createState() => _PostsScreenState();
}

class _PostsScreenState extends State<PostsScreen> {
  bool loading = true;
  bool error = false;
  List posts = [];

  @override
  void initState() {
    super.initState();
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    setState(() {
      loading = true;
      error = false;
    });

    try {
      final url = Uri.parse("https://jsonplaceholder.typicode.com/posts");
      final res = await http.get(url);

      if (res.statusCode == 200) {
        posts = jsonDecode(res.body);
        error = false;
      } else {
        error = true;
      }
    } catch (e) {
      error = true;
    }

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (error) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Failed to load posts"),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: fetchPosts,
              child: const Text("Retry"),
            )
          ],
        ),
      );
    }

    return Scaffold(
       appBar: AppBar(title: const Text("Posts")),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 12),
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = posts[index];
          return Card(
            color: Colors.blue.shade50,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(post["title"], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(post["body"]),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
