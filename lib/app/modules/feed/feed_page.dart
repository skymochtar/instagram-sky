import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../widgets/post_widget.dart';
import '../../widgets/story_widget.dart';

class FeedPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 3,
        title: Text(
          'Instagram',
          style: GoogleFonts.lobster(
            color: Colors.black,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite_border, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.send_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      // MODIFIKASI: 'body' menggunakan Column
      // untuk menampung Stories DAN Feed
      body: Column(
        children: [
          // BAGIAN 1: DAFTAR STORIES (BARU)
          _buildStories(),
          // Garis pemisah tipis
          Container(height: 1, color: Colors.grey[300]),

          Expanded(
            child: ListView.builder(
              itemCount: 15,
              itemBuilder: (context, index) {
                return PostWidget(
                  key: Key('post_${index + 1}'),
                  username: 'user_${index + 1}',
                  imageUrl: 'https://picsum.photos/id/${index + 10}/600/600',
                  avatarUrl: 'https://picsum.photos/id/${index + 50}/100/100',
                  likes: (index + 1) * 20,
                  caption:
                      'Ini adalah postingan sky ke-${index + 1}. #flutter #belajar',
                  totalComments: (index + 1) * 3,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // WIDGET untuk membangun daftar Stories
  Widget _buildStories() {
    return Container(
      height: 118, // Tinggi area stories
      child: ListView.builder(
        scrollDirection: Axis.horizontal, // Scroll menyamping
        itemCount: 15,
        itemBuilder: (context, index) {
          return StoryWidget(
            avatarUrl: 'https://picsum.photos/id/${index + 60}/100/100',
            username: 'story_${index + 1}',
          );
        },
      ),
    );
  }
}
