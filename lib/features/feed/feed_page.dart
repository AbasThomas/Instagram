import 'package:flutter/material.dart';

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Instagram',
          style: TextStyle(
            fontFamily: 'Billabong', // add custom font later in pubspec
            fontSize: 32,
          ),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.add_box_outlined), onPressed: () {}),
          IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
          IconButton(icon: const Icon(Icons.chat_bubble_outline), onPressed: () {}),
        ],
      ),
      body: ListView.builder(
        itemCount: 5, // temporary hardcoded
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Post header (avatar + username)
                ListTile(
                  leading: const CircleAvatar(
                    backgroundImage: NetworkImage('https://picsum.photos/200'), // placeholder
                  ),
                  title: const Text('username_here'),
                  trailing: const Icon(Icons.more_vert),
                ),
                // Image
                Image.network('https://picsum.photos/500/600?random=$index'),
                // Actions: like, comment, share, save
                Row(
                  children: [
                    IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
                    IconButton(icon: const Icon(Icons.chat_bubble_outline), onPressed: () {}),
                    IconButton(icon: const Icon(Icons.send), onPressed: () {}),
                    const Spacer(),
                    IconButton(icon: const Icon(Icons.bookmark_border), onPressed: () {}),
                  ],
                ),
                // Likes & caption
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text('Liked by you and 1,234 others'),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Text('username_here Some cool caption here...'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}