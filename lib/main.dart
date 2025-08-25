import 'package:api/postDetelsPage/postDetels.dart';
import 'package:api/servis/api_serves.dart';
import 'package:flutter/material.dart';
import 'models/model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<PostModel> posts = [];

  @override
  void initState() {
    super.initState();
    fetchPosts();
  }

  fetchPosts() async {
    final data = await ProductApi.fetchProducts();
    print(data.length);
    setState(() {
      posts = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: posts.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = posts[index];
          return Card(
            color: Colors.white30,
            child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Postdetels(
                        id: post.id,
                        title: post.title,
                        description: post.description,
                        category: post.category,
                        image: post.image,
                      ),
                    ),
                  );
                },

                child: ListTile(
                leading:Image.network(post.image), // ID কে টেক্সট বানিয়ে দেখাচ্ছি
                title: Text(post.title),
                  subtitle: Text(post.id.toString(),style: TextStyle(color: Colors.blue),),
              ),
            ),
          );
        },
      ),
    );
  }
}
