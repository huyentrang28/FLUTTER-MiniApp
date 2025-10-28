import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const PersonalProfileApp());
}

class PersonalProfileApp extends StatelessWidget {
  const PersonalProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Personal Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.from(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      darkTheme: ThemeData.from(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> with TickerProviderStateMixin {
  bool _isDarkMode = false;
  Color _themeColor = Colors.blue;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  
  // Profile data
  String _name = 'Nguyễn Thị Huyền Trang';
  String _title = 'Flutter Developer';
  String _description = 'Passionate about creating beautiful mobile apps';
  String _email = 'nguyenthihuyentrang@email.com';
  String _phone = '+84 123 456 789';
  final String _linkedin = 'linkedin.com/in/nguyenthihuyentrang';
  final String _github = 'github.com/huyentrang28';
  
  final List<String> _skills = ['Flutter', 'Dart', 'Firebase', 'Git', 'UI/UX Design'];
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _changeThemeColor(Color color) {
    setState(() {
      _themeColor = color;
    });
  }

  void _showEditProfileDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profile'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: const InputDecoration(labelText: 'Name'),
                controller: TextEditingController(text: _name),
                onChanged: (value) => _name = value,
              ),
              TextField(
                decoration: const InputDecoration(labelText: 'Title'),
                controller: TextEditingController(text: _title),
                onChanged: (value) => _title = value,
              ),
              TextField(
                decoration: const InputDecoration(labelText: 'Description'),
                controller: TextEditingController(text: _description),
                onChanged: (value) => _description = value,
                maxLines: 3,
              ),
              TextField(
                decoration: const InputDecoration(labelText: 'Email'),
                controller: TextEditingController(text: _email),
                onChanged: (value) => _email = value,
              ),
              TextField(
                decoration: const InputDecoration(labelText: 'Phone'),
                controller: TextEditingController(text: _phone),
                onChanged: (value) => _phone = value,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {});
              Navigator.pop(context);
              _showSnackBar('Profile updated successfully!');
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showSettingsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Settings'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SwitchListTile(
              title: const Text('Dark Mode'),
              value: _isDarkMode,
              onChanged: (value) {
                setState(() {
                  _isDarkMode = value;
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.palette),
              title: const Text('Theme Color'),
  
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.pop(context);
                _showColorPicker();
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showColorPicker() {
    final colors = [
      {'name': 'Blue', 'color': Colors.blue},
      {'name': 'Green', 'color': Colors.green},
      {'name': 'Purple', 'color': Colors.purple},
      {'name': 'Orange', 'color': Colors.orange},
      {'name': 'Red', 'color': Colors.red},
      {'name': 'Teal', 'color': Colors.teal},
      {'name': 'Pink', 'color': Colors.pink},
      {'name': 'Indigo', 'color': Colors.indigo},
    ];
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Choose Theme Color'),
        content: SizedBox(
          width: 300,
          child: GridView.builder(
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
            ),
            itemCount: colors.length,
            itemBuilder: (context, index) {
              final colorData = colors[index];
              final color = colorData['color'] as Color;
              final isSelected = color == _themeColor;
              
              return GestureDetector(
                onTap: () {
                  _changeThemeColor(color);
                  Navigator.pop(context);
                  _showSnackBar('Theme color changed to ${colorData['name']}!');
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? Colors.white : Colors.grey,
                      width: isSelected ? 4 : 2,
                    ),
                    boxShadow: isSelected ? [
                      BoxShadow(
                        color: color.withOpacity(0.5),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ] : null,
                  ),
                  child: isSelected
                      ? const Icon(Icons.check, color: Colors.white, size: 20)
                      : null,
                ),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  void _copyToClipboard(String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    _showSnackBar('$label copied to clipboard!');
  }

  void _shareProfile() {
    final shareText = '''
Name: $_name
Title: $_title
Email: $_email
Phone: $_phone
LinkedIn: $_linkedin
GitHub: $_github
''';
    Clipboard.setData(ClipboardData(text: shareText));
    _showSnackBar('Profile information copied to clipboard!');
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  List<String> get _filteredSkills {
    if (_searchQuery.isEmpty) return _skills;
    return _skills.where((skill) => 
      skill.toLowerCase().contains(_searchQuery.toLowerCase())
    ).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Personal Profile'),
          backgroundColor: _themeColor.withOpacity(0.1),
          actions: [
            IconButton(
              onPressed: _showSettingsDialog,
              icon: const Icon(Icons.settings),
              tooltip: 'Settings',
            ),
            IconButton(
              onPressed: _shareProfile,
              icon: const Icon(Icons.share),
              tooltip: 'Share Profile',
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: _showEditProfileDialog,
          tooltip: 'Edit Profile',
          backgroundColor: _themeColor,
          child: const Icon(Icons.edit),
        ),
        body: FadeTransition(
          opacity: _fadeAnimation,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Profile Avatar Section
                Card(
                  elevation: 8,
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        Hero(
                          tag: 'profile_avatar',
                          child:                         CircleAvatar(
                          radius: 60,
                          backgroundColor: _themeColor,
                          child: const Icon(
                            Icons.person,
                            size: 60,
                            color: Colors.white,
                          ),
                        ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _name,
                          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _title,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: _themeColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _description,
                          style: Theme.of(context).textTheme.bodyMedium,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // About Section
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                          Icon(
                            Icons.info_outline,
                            color: _themeColor,
                          ),
                            const SizedBox(width: 8),
                            Text(
                              'About Me',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'I am a passionate Flutter developer with 2 years of experience in mobile app development. I love creating user-friendly applications and learning new technologies.',
                          style: const TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Skills Section with Search
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                          Icon(
                            Icons.code,
                            color: _themeColor,
                          ),
                            const SizedBox(width: 8),
                            Text(
                              'Skills',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          decoration: const InputDecoration(
                            hintText: 'Search skills...',
                            prefixIcon: Icon(Icons.search),
                            border: OutlineInputBorder(),
                            isDense: true,
                          ),
                          onChanged: (value) {
                            setState(() {
                              _searchQuery = value;
                            });
                          },
                        ),
                        const SizedBox(height: 12),
                        ..._filteredSkills.map(
                          (skill) => ListTile(
                            leading: const Icon(Icons.star, color: Colors.amber),
                            title: Text(skill),
                            contentPadding: EdgeInsets.zero,
                            trailing: IconButton(
                              icon: const Icon(Icons.info_outline),
                              onPressed: () => _showSnackBar('Skill: $skill'),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Contact Section
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                          Icon(
                            Icons.contact_mail,
                            color: _themeColor,
                          ),
                            const SizedBox(width: 8),
                            Text(
                              'Contact & Social',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ListTile(
                          leading: const Icon(Icons.email, color: Colors.red),
                          title: const Text('Email'),
                          subtitle: Text(_email),
                          contentPadding: EdgeInsets.zero,
                          trailing: IconButton(
                            icon: const Icon(Icons.copy),
                            onPressed: () => _copyToClipboard(_email, 'Email'),
                          ),
                        ),
                        ListTile(
                          leading: const Icon(Icons.phone, color: Colors.green),
                          title: const Text('Phone'),
                          subtitle: Text(_phone),
                          contentPadding: EdgeInsets.zero,
                          trailing: IconButton(
                            icon: const Icon(Icons.copy),
                            onPressed: () => _copyToClipboard(_phone, 'Phone'),
                          ),
                        ),
                        ListTile(
                          leading: const Icon(Icons.link, color: Colors.blue),
                          title: const Text('LinkedIn'),
                          subtitle: Text(_linkedin),
                          contentPadding: EdgeInsets.zero,
                          trailing: IconButton(
                            icon: const Icon(Icons.copy),
                            onPressed: () => _copyToClipboard(_linkedin, 'LinkedIn'),
                          ),
                        ),
                        ListTile(
                          leading: const Icon(Icons.code, color: Colors.black),
                          title: const Text('GitHub'),
                          subtitle: Text(_github),
                          contentPadding: EdgeInsets.zero,
                          trailing: IconButton(
                            icon: const Icon(Icons.copy),
                            onPressed: () => _copyToClipboard(_github, 'GitHub'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Experience Section
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                          Icon(
                            Icons.work,
                            color: _themeColor,
                          ),
                            const SizedBox(width: 8),
                            Text(
                              'Experience',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ListTile(
                          leading: const Icon(Icons.business, color: Colors.orange),
                          title: const Text('Mobile Developer'),
                          subtitle: const Text('ABC Company • 2022 - Present'),
                          contentPadding: EdgeInsets.zero,
                          trailing: IconButton(
                            icon: const Icon(Icons.info_outline),
                            onPressed: () => _showSnackBar('Current position at ABC Company'),
                          ),
                        ),
                        ListTile(
                          leading: const Icon(Icons.school, color: Colors.purple),
                          title: const Text('Computer Science'),
                          subtitle: const Text('University XYZ • 2018 - 2022'),
                          contentPadding: EdgeInsets.zero,
                          trailing: IconButton(
                            icon: const Icon(Icons.info_outline),
                            onPressed: () => _showSnackBar('Bachelor degree in Computer Science'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Projects Section
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                          Icon(
                            Icons.folder,
                            color: _themeColor,
                          ),
                            const SizedBox(width: 8),
                            Text(
                              'Recent Projects',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ListTile(
                          leading: const Icon(Icons.mobile_friendly, color: Colors.green),
                          title: const Text('E-Commerce App'),
                          subtitle: const Text('Flutter • Firebase • 2024'),
                          contentPadding: EdgeInsets.zero,
                          trailing: IconButton(
                            icon: const Icon(Icons.open_in_new),
                            onPressed: () => _showSnackBar('Opening project details...'),
                          ),
                        ),
                        ListTile(
                          leading: const Icon(Icons.fitness_center, color: Colors.blue),
                          title: const Text('Fitness Tracker'),
                          subtitle: const Text('Flutter • SQLite • 2023'),
                          contentPadding: EdgeInsets.zero,
                          trailing: IconButton(
                            icon: const Icon(Icons.open_in_new),
                            onPressed: () => _showSnackBar('Opening project details...'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}