import 'package:flutter/material.dart';

// Main function - ang simula ng app
void main() {
  runApp(const InstaXApp());
}

// 1. Ang pinaka-ugat (root) na widget ng application
class InstaXApp extends StatelessWidget {
  const InstaXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'InstaX',
      debugShowCheckedModeBanner: false, // Tinatanggal ang "debug" banner
      theme: ThemeData.dark().copyWith(
        // Dark theme na karaniwan sa mga social media app
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.black,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

// 2. Ang main screen na may hawak ng navigation logic
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

// 3. Ang State class para sa MainScreen
class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Listahan ng mga screen na ipapakita sa bawat tab
  static final List<Widget> _widgetOptions = <Widget>[
    const HomeFeed(),       // Index 0: Home
    const ExploreScreen(),    // Index 1: Explore
    const ProfileScreen(),    // Index 2: Profile
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Itinatago ang main AppBar kung nasa Explore o Profile screen
    final bool showAppBar = _selectedIndex == 0;

    return Scaffold(
      appBar: showAppBar
          ? AppBar(
        title: const Text('InstaX', style: TextStyle(fontFamily: 'Billabong', fontSize: 32)),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_box_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.send_outlined),
            onPressed: () {},
          ),
        ],
      )
          : null, // Walang AppBar para sa ibang screens
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        showSelectedLabels: false, // Para malinis tingnan
        showUnselectedLabels: false,
      ),
    );
  }
}

// 4. Ang Explore screen na may search bar
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Container(
          height: 40,
          decoration: BoxDecoration(
            color: Colors.grey.shade800,
            borderRadius: BorderRadius.circular(10),
          ),
          child: TextField(
            controller: _searchController,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              hintText: 'Search',
              hintStyle: TextStyle(color: Colors.grey),
              prefixIcon: Icon(Icons.search, color: Colors.grey),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 8.0),
            ),
            onChanged: (value) {
              // Dito ilalagay ang search logic
            },
          ),
        ),
      ),
      body: Center(
        child: Text(
          'Search for users, tags, and content.',
          style: TextStyle(color: Colors.grey.shade400),
        ),
      ),
    );
  }
}

// 5. Ang scrollable home feed widget (NA-UPDATE AT DINAGDAGAN)
class HomeFeed extends StatelessWidget {
  const HomeFeed({super.key});

  // --- BINAGO: Pinalitan ang lahat ng URLs at dinagdagan ang mga posts ---
  final List<Post> posts = const [
    Post(
      username: 'Monkey D Luffy',
      userAvatarUrl: 'https://jpbound.com/wp-content/uploads/2022/11/l-intro-1642184804-1080x607.jpg',
      type: PostType.image,
      imageUrl: 'https://images-wixmp-ed30a86b8c4ca887773594c2.wixmp.com/f/38a3a2c2-b221-4b00-9fef-32dc3ac4e0c1/d9vizzo-d4e851f4-d634-4c52-a295-a3b63cc34883.jpg/v1/fill/w_799,h_571,q_75,strp/boa_hancock_and_luffy_by_crispelter_d9vizzo-fullview.jpg?token=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJ1cm46YXBwOjdlMGQxODg5ODIyNjQzNzNhNWYwZDQxNWVhMGQyNmUwIiwiaXNzIjoidXJuOmFwcDo3ZTBkMTg4OTgyMjY0MzczYTVmMGQ0MTVlYTBkMjZlMCIsIm9iaiI6W1t7ImhlaWdodCI6Ijw9NTcxIiwicGF0aCI6IlwvZlwvMzhhM2EyYzItYjIyMS00YjAwLTlmZWYtMzJkYzNhYzRlMGMxXC9kOXZpenpvLWQ0ZTg1MWY0LWQ2MzQtNGM1Mi1hMjk1LWEzYjYzY2MzNDg4My5qcGciLCJ3aWR0aCI6Ijw9Nzk5In1dXSwiYXVkIjpbInVybjpzZXJ2aWNlOmltYWdlLm9wZXJhdGlvbnMiXX0.i1kP_9eV-4c2zXzz_CnTt9yharhLmskZKdkB0OcHrT0',
      textContent: 'masaya at nakakakilig na tambalan, kulit at lambing sa iisang eksena.',
      likeCount: 123,
      commentCount: 15,
    ),
    Post(
      username: 'Sung Jin Wo',
      userAvatarUrl: 'https://tse4.mm.bing.net/th/id/OIP.PXeRn9D8Frt1y27IMPv47AHaLY?rs=1&pid=ImgDetMain&o=7&rm=3',
      type: PostType.image,
      imageUrl: 'https://external-preview.redd.it/0YnW46YNvekVHc9vECVUpMs8vfTUk-ogahoht5YTqKw.png?format=pjpg&auto=webp&s=3b78761dad96b25a9c21883aec56634fe949a9e2',
      textContent: 'tahimik na hari at tapat na anino, lakas at katapatan sa bawat laban.! 🚀',
      likeCount: 432,
      commentCount: 45,
    ),
    Post(
      username: 'Kakarot',
      userAvatarUrl: 'https://tse4.mm.bing.net/th/id/OIP.QOBwJ9z4QkFrEdLt5Zz6BwAAAA?rs=1&pid=ImgDetMain&o=7&rm=3',
      type: PostType.image,
      imageUrl: 'https://tse4.mm.bing.net/th/id/OIP.E-yqbhFukQXQEqM3_6c6SQHaEK?w=3840&h=2160&rs=1&pid=ImgDetMain&o=7&rm=3',
      textContent: 'sagupaan ng walang hanggang lakas at sukdulang determinasyon.',
      likeCount: 1890,
      commentCount: 210,
    ),
    Post(
      username: 'Roronoa Zoro',
      userAvatarUrl: 'https://static.wikia.nocookie.net/glad-you-came/images/a/a2/Zoro.png/revision/latest/scale-to-width-down/1200?cb=20230710081928',
      type: PostType.image,
      imageUrl: 'https://tse2.mm.bing.net/th/id/OIP.VBVhM0PePD-Ww8rxTPiKtAHaEK?rs=1&pid=ImgDetMain&o=7&rm=3',
      textContent: 'Just discovered a new state management library for Flutter. It\'s a game changer!',
      likeCount: 58,
      commentCount: 12,
    ),
    Post(
      username: 'Naruto',
      userAvatarUrl: 'https://tse4.mm.bing.net/th/id/OIP.qgaHp3pLoMD1Xv7VhkxVFwHaEo?rs=1&pid=ImgDetMain&o=7&rm=3',
      type: PostType.image,
      imageUrl: 'https://tse1.mm.bing.net/th/id/OIP.TeJgwuCLGtaEFJoZI9Se1QHaEK?rs=1&pid=ImgDetMain&o=7&rm=3',
      textContent: 'tunggalian ng magkaibigan, apoy ng pangarap laban sa anino ng paghihiganti.',
      likeCount: 2543,
      commentCount: 312,
    ),
    // --- MGA BAGONG DAGDAG NA POSTS ---
    Post(
      username: 'Sanji',
      userAvatarUrl: 'https://i.pinimg.com/originals/ca/c9/44/cac9442c9b8aa4b369fd30d7ed0e5e20.jpg',
      type: PostType.image,
      imageUrl: 'https://picsum.photos/id/1060/600/400',
      textContent: 'Delicious pasta night! 🍝 #food #pasta #homemade',
      likeCount: 987,
      commentCount: 88,
    ),
    Post(
      username: 'pet_lover_corner',
      userAvatarUrl: 'https://picsum.photos/id/237/100/100',
      type: PostType.image,
      imageUrl: 'https://picsum.photos/id/1074/600/400',
      textContent: 'My best friend enjoying the sun. 🐶❤️ #dogsofinsta #petlove',
      likeCount: 3451,
      commentCount: 450,
    ),
    Post(
      username: 'city_explorer',
      userAvatarUrl: 'https://picsum.photos/id/80/100/100',
      type: PostType.image,
      imageUrl: 'https://picsum.photos/id/1084/600/400',
      textContent: 'The city that never sleeps. #newyork #cityscape #travel',
      likeCount: 5678,
      commentCount: 621,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (BuildContext context, int index) {
        return PostCard(post: posts[index]);
      },
    );
  }
}

// 6. Ang pinaka-main na Profile Screen widget
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const HomeFeed homeFeed = HomeFeed();

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Text(
              'jeffrey_gorres',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Icon(Icons.keyboard_arrow_down),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_box_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {},
          ),
        ],
      ),
      body: DefaultTabController(
        length: 2, // Para sa "Posts" at "Tagged" tabs
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              const SliverToBoxAdapter(
                child: ProfileHeader(),
              ),
            ];
          },
          body: ProfilePostGrid(posts: homeFeed.posts),
        ),
      ),
    );
  }
}

// 7. Ang header section ng profile page
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 40,
                // --- BINAGO: Gumagamit na ng gumaganang URL ---
                backgroundImage: NetworkImage('https://i.ytimg.com/vi/G7c5Rei5Ru4/oar2.jpg?sqp=-oaymwEkCJUDENAFSFqQAgHyq4qpAxMIARUAAAAAJQAAyEI9AICiQ3gB&rs=AOn4CLBjE9LKULkBKGBxd_1ctzueTIR1CQ'),
              ),
              const Spacer(),
              // Profile stats
              const Column(
                children: [
                  Text("8", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  Text("Posts"),
                ],
              ),
              const SizedBox(width: 24),
              const Column(
                children: [
                  Text("1.2k", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  Text("Followers"),
                ],
              ),
              const SizedBox(width: 24),
              const Column(
                children: [
                  Text("580", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  Text("Following"),
                ],
              ),
              const Spacer(),
            ],
          ),
          const SizedBox(height: 12),
          // Pangalan at bio
          const Text(
            'Jeffrey Gorres',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            'Flutter Developer | Tech Enthusiast\nBuilding beautiful apps one widget at a time. 🚀',
            style: TextStyle(height: 1.4),
          ),
          const SizedBox(height: 16),
          // Action buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.grey.shade700),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () {},
                  child: const Text('Edit Profile', style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

// 8. Ang grid na nagpapakita ng mga post ng user
class ProfilePostGrid extends StatelessWidget {
  final List<Post> posts;
  const ProfilePostGrid({super.key, required this.posts});

  @override
  Widget build(BuildContext context) {
    // Sinasala para kunin lang ang mga post na may image
    final imagePosts = posts.where((post) => post.type == PostType.image).toList();

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(), // Mahalaga para sa NestedScrollView
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // 3 columns
        crossAxisSpacing: 2,
        mainAxisSpacing: 2,
      ),
      itemCount: imagePosts.length,
      itemBuilder: (context, index) {
        return Image.network(
          imagePosts[index].imageUrl!,
          fit: BoxFit.cover,
        );
      },
    );
  }
}

// --- DATA MODELS AT WIDGETS PARA SA POSTS ---

enum PostType { text, image }

class Post {
  final String username;
  final String userAvatarUrl;
  final PostType type;
  final String? textContent;
  final String? imageUrl;
  final int likeCount;
  final int commentCount;

  const Post({
    required this.username,
    required this.userAvatarUrl,
    required this.type,
    this.textContent,
    this.imageUrl,
    this.likeCount = 0,
    this.commentCount = 0,
  });
}

class PostCard extends StatelessWidget {
  final Post post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade800, width: 0.5)),
      ),
      padding: const EdgeInsets.only(top: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Post Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundImage: NetworkImage(post.userAvatarUrl),
                  radius: 16,
                ),
                const SizedBox(width: 8),
                Text(
                  post.username,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.more_horiz),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Post Content: Image o Text
          if (post.type == PostType.image && post.imageUrl != null)
            Image.network(
              post.imageUrl!,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          if (post.type == PostType.text && post.textContent != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Text(
                post.textContent!,
                style: const TextStyle(fontSize: 16.0),
              ),
            ),

          const SizedBox(height: 8),

          // Action Bar
          Row(
            children: [
              IconButton(icon: const Icon(Icons.favorite_border), onPressed: () {}),
              IconButton(icon: const Icon(Icons.chat_bubble_outline), onPressed: () {}),
              IconButton(icon: const Icon(Icons.repeat), onPressed: () {}),
              const Spacer(),
              IconButton(icon: const Icon(Icons.bookmark_border), onPressed: () {}),
            ],
          ),

          // Likes at Caption
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${post.likeCount} likes', style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                if (post.type == PostType.image && post.textContent != null)
                  RichText(
                    text: TextSpan(
                      style: DefaultTextStyle.of(context).style,
                      children: <TextSpan>[
                        TextSpan(text: post.username, style: const TextStyle(fontWeight: FontWeight.bold)),
                        const TextSpan(text: ' '),
                        TextSpan(text: post.textContent!),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}