import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReelWidget extends StatelessWidget {
  final String username;
  final String caption;
  final String videoUrl;

  const ReelWidget({
    Key? key,
    required this.username,
    required this.caption,
    required this.videoUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(

      fit: StackFit.expand,
      children: [

        Image.network(
          videoUrl,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(color: Colors.black);
          },
          errorBuilder: (context, error, stackTrace) =>
              Container(color: Colors.black, child: Icon(Icons.error, color: Colors.white)),
        ),

        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end, 
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '@$username',
                          style: GoogleFonts.roboto(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            shadows: [Shadow(blurRadius: 2)],
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          caption,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.roboto(
                            color: Colors.white,
                            fontSize: 14,
                            shadows: [Shadow(blurRadius: 2)],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Column(
                    children: [
                      _buildReelIconButton(Icons.favorite_border, '1.2M'),
                      SizedBox(height: 15),
                      _buildReelIconButton(Icons.comment_outlined, '4.5K'),
                      SizedBox(height: 15),
                      _buildReelIconButton(Icons.send_outlined, 'Share'),
                      SizedBox(height: 15),
                      Icon(Icons.more_vert, color: Colors.white, size: 30),
                    ],
                  )
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReelIconButton(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 30),
        SizedBox(height: 5),
        Text(
          label,
          style: GoogleFonts.roboto(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        )
      ],
    );
  }
}
