import 'package:flutter/material.dart';

void main() {
  runApp(FacebookApp());
}

class FacebookApp extends StatelessWidget {
  const FacebookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: FacebookHomePage(),
    );
  }
}

class FacebookHomePage extends StatelessWidget {
  final List<Map<String, String>> stories = const [
    {'name': 'YOU'},
    {'name': 'Mohammed'},
    {'name': 'Adam'},
    {'name': 'Ali'},
    {'name': 'Rabie'},
    {'name': 'Najm'},
  ];

  const FacebookHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'facebook',
          style: TextStyle(
            color: Color(0xFF1877F2),
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.add_box_outlined, color: Colors.black87)),
          IconButton(onPressed: () {}, icon: Icon(Icons.search, color: Colors.black87)),
          IconButton(onPressed: () {}, icon: Icon(Icons.message_outlined, color: Colors.black87)),
        ],
      ),
      body: ListView(
        children: [
          _IconsRow(),
          _TxtFilld(),
          Divider(height: 5, thickness: 5, color: Colors.grey.shade200),
          _Stories(stories: stories),
          Divider(height: 5, thickness: 5, color: Colors.grey.shade200),
          _PostCard(
            name: 'Mohammed Al-Mamri',
            text: 'Good Morning.',
          ),
          _PostCard(
            name: 'Mohammed Al-Mamri',
            text: 'Good Morning.',
          ),
        ],
      ),
    );
  }
}

class _IconsRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _IconBadge(icon: Icons.menu),
          _IconBadge(icon: Icons.notifications_none),
          _IconBadge(icon: Icons.storefront_outlined),
          _IconBadge(icon: Icons.groups_2_outlined),
          _IconBadge(icon: Icons.video_collection_outlined),
          _IconBadge(icon: Icons.home_filled, isActive: true),
        ],
      ),
    );
  }
}

class _IconBadge extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  
  _IconBadge({required this.icon, this.isActive = false});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: isActive ? Color(0xFF1877F2).withOpacity(0.1) : Colors.transparent,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: isActive ? Color(0xFF1877F2) : Colors.black87),
    );
  }
}

class _TxtFilld extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
     padding: EdgeInsets.all(12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: Colors.grey.shade400,
          ),
          SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                filled: true,
                hintText: "What is on your mind?",
                fillColor: Colors.grey.shade200,
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(width: 8),
          Icon(Icons.image_outlined, color: Colors.green),
        ],
      ),
    );
  }
}

class _Stories extends StatelessWidget {
  final List<Map<String, String>> stories;

  _Stories({required this.stories});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        padding: EdgeInsets.all(2),
        scrollDirection: Axis.horizontal,
        itemCount: stories.length,
        itemBuilder: (context, index) {
          final item = stories[index];
          return _StoryCard(name: item['name']!);
        },
      ),
    );
  }
}

class _StoryCard extends StatelessWidget {
  final String name;

  _StoryCard({required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      margin: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.grey.shade400,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          Positioned(
            left: 8,
            top: 8,
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Colors.blueGrey.shade700,
              child: Text(name[0],style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Positioned(
            left: 8,
            bottom: 10,
              child: Text( name,style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
              ),
          ),
        ],
      ),
    );
  }
}

class _PostCard extends StatelessWidget {
  final String name;
  final String text;

  _PostCard({required this.name, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical:2),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              blurRadius: 16,
              color: Colors.black12,
            ),
          ],
        ),
        child: Column(
         crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(8),
              child: Row(
               children: [
                  CircleAvatar(radius: 20, backgroundColor: Colors.grey.shade400),
                  SizedBox(width: 10),
                  Text(name, style: TextStyle(fontWeight: FontWeight.w700)),
                  SizedBox(width: 120),
                  Icon(Icons.more_horiz),
                  SizedBox(width: 6),
                  Icon(Icons.close),
                ],
              ),
            ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Text(text),
              ),
            Container(
              height: 220,
              color: Colors.grey.shade300,
            ),
            Padding(
              padding: EdgeInsets.all(3),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _ActionButton(icon: Icons.thumb_up_off_alt, label: 'Like'),
                  _ActionButton(icon: Icons.mode_comment_outlined, label: 'Comment'),
                  _ActionButton(icon: Icons.share_outlined, label: 'Share'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  _ActionButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 20, color: Colors.black54),
      label: Text(label, style: TextStyle(color: Colors.black87)),
    );
  }
}