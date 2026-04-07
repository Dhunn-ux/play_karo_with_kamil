import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const PlayKaroApp());
}

class PlayKaroApp extends StatelessWidget {
  const PlayKaroApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Play Karo',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1F1F1F),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F0F0F),
      ),
      home: const MainApp(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Main Navigation App
class MainApp extends StatefulWidget {
  const MainApp({Key? key}) : super(key: key);

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _selectedIndex = 0;
  String? _selectedVideoId;

  final List<Map<String, String>> _videos = [
    {
      'id': '1',
      'title': 'Amazing Gaming Series - Part 1',
      'channel': 'Pro Gamers Channel',
      'views': '1.2M',
      'likes': '45K',
      'date': '2 days ago',
      'thumbnail': '🎮',
      'duration': '12:34',
    },
    {
      'id': '2',
      'title': 'Web Development Tutorial 2024',
      'channel': 'Code Masters',
      'views': '856K',
      'likes': '32K',
      'date': '1 week ago',
      'thumbnail': '💻',
      'duration': '45:20',
    },
    {
      'id': '3',
      'title': 'Music Production Beats',
      'channel': 'Beat Producers',
      'views': '542K',
      'likes': '28K',
      'date': '5 days ago',
      'thumbnail': '🎵',
      'duration': '23:15',
    },
    {
      'id': '4',
      'title': 'Fitness Challenge 30 Days',
      'channel': 'Fit Life',
      'views': '2.3M',
      'likes': '89K',
      'date': '5 days ago',
      'thumbnail': '💪',
      'duration': '18:45',
    },
    {
      'id': '5',
      'title': 'Cooking Masterclass',
      'channel': 'Chef Studio',
      'views': '678K',
      'likes': '41K',
      'date': '1 day ago',
      'thumbnail': '🍳',
      'duration': '35:50',
    },
  ];

  final List<Map<String, String>> _channels = [
    {'name': 'Pro Gamers Channel', 'subscribers': '2.3M', 'emoji': '🎮'},
    {'name': 'Code Masters', 'subscribers': '1.8M', 'emoji': '💻'},
    {'name': 'Beat Producers', 'subscribers': '945K', 'emoji': '🎵'},
    {'name': 'Fit Life', 'subscribers': '3.1M', 'emoji': '💪'},
    {'name': 'Chef Studio', 'subscribers': '1.2M', 'emoji': '🍳'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF1F1F1F),
        title: Text(
          _getAppBarTitle(),
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {
              _showSearchDialog();
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white),
            onPressed: () {
              _showNotificationsDrawer();
            },
          ),
        ],
      ),
      body: _buildPage(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() => _selectedIndex = index);
        },
        backgroundColor: const Color(0xFF1F1F1F),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.subscriptions),
            label: 'Subscriptions',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(
            icon: Icon(Icons.library_add),
            label: 'Library',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.trending_up),
            label: 'Trending',
          ),
        ],
      ),
    );
  }

  String _getAppBarTitle() {
    switch (_selectedIndex) {
      case 0:
        return 'Play Karo';
      case 1:
        return 'Subscriptions';
      case 2:
        return 'Profile';
      case 3:
        return 'Library';
      case 4:
        return 'Trending';
      default:
        return 'Play Karo';
    }
  }

  Widget _buildPage() {
    if (_selectedVideoId != null && _selectedIndex == 0) {
      return VideoPlayerPage(
        video: _videos.firstWhere((v) => v['id'] == _selectedVideoId),
        onBack: () => setState(() => _selectedVideoId = null),
      );
    }

    switch (_selectedIndex) {
      case 0:
        return HomePage(
          videos: _videos,
          onVideoSelected: (id) {
            setState(() => _selectedVideoId = id);
          },
        );
      case 1:
        return SubscriptionsPage(channels: _channels);
      case 2:
        return const ProfilePage();
      case 3:
        return LibraryPage(videos: _videos);
      case 4:
        return TrendingPage(videos: _videos);
      default:
        return HomePage(
          videos: _videos,
          onVideoSelected: (id) {
            setState(() => _selectedVideoId = id);
          },
        );
    }
  }

  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return const SearchPage();
      },
    );
  }

  void _showNotificationsDrawer() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1F1F1F),
      builder: (BuildContext context) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.7,
          child: const NotificationsPage(),
        );
      },
    );
  }
}

// HOME PAGE
class HomePage extends StatefulWidget {
  final List<Map<String, String>> videos;
  final Function(String) onVideoSelected;

  const HomePage({
    Key? key,
    required this.videos,
    required this.onVideoSelected,
  }) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late ScrollController _scrollController;
  bool _showBackToTop = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(() {
      setState(() {
        _showBackToTop = _scrollController.offset > 200;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ListView(
          controller: _scrollController,
          padding: const EdgeInsets.only(bottom: 16),
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search videos...',
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, color: Colors.grey),
                  filled: true,
                  fillColor: const Color(0xFF272727),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                ),
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                'Recommended for you',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            ...widget.videos.map((video) {
              return VideoCardWidget(
                video: video,
                onTap: () => widget.onVideoSelected(video['id']!),
              );
            }).toList(),
          ],
        ),
        if (_showBackToTop)
          Positioned(
            bottom: 80,
            right: 16,
            child: FloatingActionButton(
              mini: true,
              backgroundColor: Colors.red,
              onPressed: () {
                _scrollController.animateTo(
                  0,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              },
              child: const Icon(Icons.arrow_upward, color: Colors.white),
            ),
          ),
      ],
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}

// VIDEO PLAYER PAGE
class VideoPlayerPage extends StatelessWidget {
  final Map<String, String> video;
  final VoidCallback onBack;

  const VideoPlayerPage({Key? key, required this.video, required this.onBack})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF1F1F1F),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: onBack,
        ),
        title: const Text('Now Playing', style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 250,
              color: Colors.black,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      video['thumbnail']!,
                      style: const TextStyle(fontSize: 80),
                    ),
                    const SizedBox(height: 16),
                    const Icon(
                      Icons.play_circle,
                      size: 60,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    video['title']!,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${video['views']} views • ${video['date']}',
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _ActionButton(
                        icon: Icons.thumb_up,
                        label: video['likes']!,
                      ),
                      _ActionButton(icon: Icons.thumb_down, label: 'Dislike'),
                      _ActionButton(icon: Icons.share, label: 'Share'),
                      _ActionButton(icon: Icons.download, label: 'Save'),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Channel',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Center(
                          child: Text(
                            video['thumbnail']!,
                            style: const TextStyle(fontSize: 28),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              video['channel']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const Text(
                              '2.3M subscribers',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        onPressed: () {},
                        child: const Text('Subscribe'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Watch this amazing video and enjoy! Don\'t forget to like, comment, and subscribe for more content.',
                    style: TextStyle(color: Colors.grey, height: 1.5),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Comments',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _CommentWidget(
                    author: 'John Doe',
                    comment: 'Amazing video! Love it!',
                    likes: '234',
                  ),
                  _CommentWidget(
                    author: 'Jane Smith',
                    comment: 'Great content, thanks for sharing!',
                    likes: '156',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// SUBSCRIPTIONS PAGE
class SubscriptionsPage extends StatelessWidget {
  final List<Map<String, String>> channels;

  const SubscriptionsPage({Key? key, required this.channels}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Your Subscriptions',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        ...channels.map((channel) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF272727),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                  child: Text(
                    channel['emoji']!,
                    style: const TextStyle(fontSize: 28),
                  ),
                ),
              ),
              title: Text(
                channel['name']!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              subtitle: Text(
                '${channel['subscribers']} subscribers',
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
              trailing: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () {},
                child: const Text(
                  'View',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          );
        }).toList(),
      ],
    );
  }
}

// SEARCH PAGE
class SearchPage extends StatefulWidget {
  const SearchPage({Key? key}) : super(key: key);

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String _searchQuery = '';

  final List<String> _suggestions = [
    'Gaming Tutorials',
    'Web Development',
    'Fitness',
    'Music Production',
    'Cooking',
    'Travel Vlog',
    'Business Tips',
    'Technology News',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF1F1F1F),
        title: const Text(
          'Search',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) {
                setState(() => _searchQuery = value);
              },
              autofocus: true,
              decoration: InputDecoration(
                hintText: 'Search videos, channels...',
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: const Color(0xFF272727),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          Expanded(
            child: _searchQuery.isEmpty
                ? ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      const Text(
                        'Popular Searches',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _suggestions.map((suggestion) {
                          return Chip(
                            label: Text(suggestion),
                            backgroundColor: const Color(0xFF272727),
                            labelStyle: const TextStyle(color: Colors.white),
                            onDeleted: () {},
                          );
                        }).toList(),
                      ),
                    ],
                  )
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      Text(
                        'Search results for "$_searchQuery"',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ...[1, 2, 3].map((i) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF272727),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ListTile(
                            leading: Container(
                              width: 100,
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.black87,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.video_library,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                            title: Text(
                              'Video result $i - $_searchQuery',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            subtitle: const Text(
                              'Channel Name • 1.2M views',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

// PROFILE PAGE
class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(50),
              ),
              child: const Center(
                child: Icon(Icons.person, size: 60, color: Colors.white),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Your Channel',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            const Text('@your_username', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _StatWidget(label: 'Subscribers', value: '0'),
                _StatWidget(label: 'Videos', value: '0'),
                _StatWidget(label: 'Views', value: '0'),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                onPressed: () {},
                child: const Text(
                  'Customize Channel',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                onPressed: () {},
                child: const Text(
                  'Upload Video',
                  style: TextStyle(color: Colors.red, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Divider(color: Color(0xFF272727)),
            const SizedBox(height: 16),
            _MenuItemWidget(
              icon: Icons.history,
              title: 'Watch History',
              onTap: () {},
            ),
            _MenuItemWidget(
              icon: Icons.favorite,
              title: 'Liked Videos',
              onTap: () {},
            ),
            _MenuItemWidget(
              icon: Icons.bookmark,
              title: 'Saved Playlists',
              onTap: () {},
            ),
            _MenuItemWidget(
              icon: Icons.settings,
              title: 'Settings',
              onTap: () {},
            ),
            _MenuItemWidget(
              icon: Icons.help,
              title: 'Help & Feedback',
              onTap: () {},
            ),
            _MenuItemWidget(
              icon: Icons.logout,
              title: 'Sign Out',
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}

// LIBRARY PAGE
class LibraryPage extends StatefulWidget {
  final List<Map<String, String>> videos;

  const LibraryPage({Key? key, required this.videos}) : super(key: key);

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: const Color(0xFF1F1F1F),
          child: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'All'),
              Tab(text: 'Liked'),
              Tab(text: 'Watched'),
              Tab(text: 'Playlists'),
            ],
            labelColor: Colors.red,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.red,
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildLibraryList(widget.videos),
              _buildLibraryList(widget.videos.take(2).toList()),
              _buildLibraryList(widget.videos.take(3).toList()),
              _buildPlaylistView(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLibraryList(List<Map<String, String>> videos) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: videos
          .map((video) => VideoCardWidget(video: video, onTap: () {}))
          .toList(),
    );
  }

  Widget _buildPlaylistView() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _PlaylistCard(title: 'Gaming Playlist', videoCount: 12, onTap: () {}),
        _PlaylistCard(title: 'Web Dev Tutorials', videoCount: 8, onTap: () {}),
        _PlaylistCard(title: 'Music Mix', videoCount: 25, onTap: () {}),
      ],
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}

// TRENDING PAGE
class TrendingPage extends StatelessWidget {
  final List<Map<String, String>> videos;

  const TrendingPage({Key? key, required this.videos}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Trending Now',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        ...videos.asMap().entries.map((entry) {
          int index = entry.key + 1;
          var video = entry.value;
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF272727),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Center(
                  child: Text(
                    '#$index',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              title: Text(
                video['title']!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Text(
                '${video['views']} views',
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
              trailing: const Icon(Icons.play_arrow, color: Colors.red),
            ),
          );
        }).toList(),
      ],
    );
  }
}

// NOTIFICATIONS PAGE
class NotificationsPage extends StatelessWidget {
  const NotificationsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Notifications',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 16),
        _NotificationWidget(
          icon: Icons.video_library,
          title: 'Pro Gamers Channel',
          message: 'uploaded a new video',
          time: '2 hours ago',
        ),
        _NotificationWidget(
          icon: Icons.favorite,
          title: 'Someone liked your comment',
          message: 'on "Amazing Gaming Series"',
          time: '5 hours ago',
        ),
        _NotificationWidget(
          icon: Icons.person_add,
          title: 'Code Masters',
          message: 'has posted new content',
          time: '1 day ago',
        ),
        _NotificationWidget(
          icon: Icons.comment,
          title: 'New reply to your comment',
          message: 'on "Web Development Tutorial"',
          time: '2 days ago',
        ),
        _NotificationWidget(
          icon: Icons.video_library,
          title: 'Fit Life',
          message: 'uploaded a new video',
          time: '3 days ago',
        ),
      ],
    );
  }
}

// REUSABLE WIDGETS

class VideoCardWidget extends StatelessWidget {
  final Map<String, String> video;
  final VoidCallback onTap;

  const VideoCardWidget({Key? key, required this.video, required this.onTap})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF272727),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          video['thumbnail']!,
                          style: const TextStyle(fontSize: 60),
                        ),
                        const SizedBox(height: 8),
                        const Icon(
                          Icons.play_circle,
                          size: 40,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black87,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      video['duration']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    video['title']!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 14,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    video['channel']!,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${video['views']} views • ${video['date']}',
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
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

  const _ActionButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconButton(
          icon: Icon(icon, color: Colors.grey),
          onPressed: () {},
        ),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}

class _CommentWidget extends StatelessWidget {
  final String author;
  final String comment;
  final String likes;

  const _CommentWidget({
    required this.author,
    required this.comment,
    required this.likes,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF272727),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            author,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 4),
          Text(comment, style: const TextStyle(color: Colors.white)),
          const SizedBox(height: 8),
          Text(
            '$likes likes',
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _StatWidget extends StatelessWidget {
  final String label;
  final String value;

  const _StatWidget({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}

class _MenuItemWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _MenuItemWidget({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: Colors.white),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        trailing: const Icon(Icons.arrow_forward, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}

class _PlaylistCard extends StatelessWidget {
  final String title;
  final int videoCount;
  final VoidCallback onTap;

  const _PlaylistCard({
    required this.title,
    required this.videoCount,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF272727),
          borderRadius: BorderRadius.circular(8),
        ),
        child: ListTile(
          leading: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Center(
              child: Icon(Icons.playlist_play, color: Colors.white, size: 32),
            ),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          subtitle: Text(
            '$videoCount videos',
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ),
      ),
    );
  }
}

class _NotificationWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String time;

  const _NotificationWidget({
    required this.icon,
    required this.title,
    required this.message,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF272727),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Icon(icon, color: Colors.white),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        subtitle: Text(
          '$message • $time',
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
        trailing: const Icon(Icons.arrow_forward, color: Colors.grey),
      ),
    );
  }
}
