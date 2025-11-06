import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class PostWidget extends StatefulWidget {
  final String username;
  final String imageUrl;
  final String avatarUrl;
  final int likes;
  final String caption;
  final int totalComments;

  const PostWidget({
    Key? key,
    required this.username,
    required this.imageUrl,
    required this.avatarUrl,
    required this.likes,
    required this.caption,
    required this.totalComments,
  }) : super(key: key);

  @override
  State<PostWidget> createState() => _PostWidgetState();
}

class _PostWidgetState extends State<PostWidget> {
  bool _isLiked = false;
  late int _totalLikes;

  @override
  void initState() {
    super.initState();
    _totalLikes = widget.likes;
  }

  void _toggleLike() {
    setState(() {
      if (_isLiked) {
        _isLiked = false;
        _totalLikes -= 1;
      } else {
        _isLiked = true;
        _totalLikes += 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundImage: NetworkImage(widget.avatarUrl),
                ),
                SizedBox(width: 8),
                Text(
                  widget.username,
                  style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
                ),
                Spacer(),
                Icon(Icons.more_horiz),
              ],
            ),
          ),

          Image.network(
            widget.imageUrl,
            fit: BoxFit.cover,
            width: double.infinity,
            height: 400,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 400,
                color: Colors.grey[300],
                child: Center(
                  child: Icon(Icons.error_outline, color: Colors.grey[600]),
                ),
              );
            },
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                IconButton(
                  onPressed: _toggleLike,
                  icon: Icon(
                    _isLiked ? Icons.favorite : Icons.favorite_border,
                    color: _isLiked ? Colors.red : Colors.black,
                    size: 28,
                  ),
                ),
                Icon(Icons.chat_bubble_outline, size: 28),
                SizedBox(width: 12),
                Icon(Icons.send_outlined, size: 28),
                Spacer(),
                Icon(Icons.bookmark_border, size: 28),
              ],
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              '$_totalLikes likes',
              style: GoogleFonts.roboto(fontWeight: FontWeight.bold),
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.roboto(color: Colors.black),
                children: [
                  TextSpan(
                    text: widget.username,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(
                    text: ' ${widget.caption}',
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Text(
              'View all ${widget.totalComments} comments',
              style: GoogleFonts.roboto(color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }
}
