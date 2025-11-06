import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../widgets/profile_stat_widget.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _isGridActive = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Text(
          'Castore',
          style: GoogleFonts.roboto(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.add_box_outlined, color: Colors.black),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.menu, color: Colors.black),
          ),
        ],
      ),
      // gunakan ListView agar seluruh halaman bisa di-scroll
      body: ListView(
        children: [
          _buildProfileHeader(),
          _buildActionButtons(),

          Container(
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: IconButton(
                    onPressed: () {
                      setState(() {
                        _isGridActive = true;
                      });
                    },
                    icon: Icon(
                      Icons.grid_on_outlined,
                      color: _isGridActive ? Colors.blue : Colors.black,
                    ),
                  ),
                ),
                Expanded(
                  child: IconButton(
                    onPressed: () {
                      setState(() {
                        _isGridActive = false;
                      });
                    },
                    icon: Icon(
                      Icons.person_pin_outlined,
                      color: !_isGridActive ? Colors.blue : Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),

          _isGridActive ? _buildPostsGrid() : _buildTagsGrid(),
        ],
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 45,
                backgroundImage: NetworkImage(
                  'https://i.pinimg.com/originals/52/89/ed/5289edc6cc1c0148cb4c8c1f32acd2f2.png',
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ProfileStatWidget(count: '89', label: 'Posts'),
                    ProfileStatWidget(count: '1.2K', label: 'Followers'),
                    ProfileStatWidget(count: '745', label: 'Following'),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            'SkyMochtar',
            style: GoogleFonts.roboto(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Text(
            'Hunter Erudition. \nFlutter Developer.',
            style: GoogleFonts.roboto(fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () {},
              child: Text('Edit Profile'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.black, // Warna teks
                side: BorderSide(color: Colors.grey[400]!), // Warna border
              ),
            ),
          ),
          SizedBox(width: 10),
          OutlinedButton(
            onPressed: () {},
            child: Icon(Icons.person_add_outlined, color: Colors.black),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.black,
              side: BorderSide(color: Colors.grey[400]!),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildPostsGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
      ),
      itemCount: 89,
      itemBuilder: (context, index) {
        return Image.network(
          'https://picsum.photos/id/${index + 100}/200/200',
          fit: BoxFit.cover,
          errorBuilder:
              (context, error, stackTrace) => Icon(Icons.error_outline),
        );
      },
    );
  }

  Widget _buildTagsGrid() {
    return Container(
      height: 400, 
      child: Center(
        child: Text(
          'Halaman "Tags" Masih Kosong',
          style: GoogleFonts.roboto(fontSize: 18, color: Colors.grey),
        ),
      ),
    );
  }
}
