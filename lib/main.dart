import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Contactly',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F5F9),
        fontFamily: 'SF Pro Display',
      ),
      home: const UserListScreen(),
    );
  }
}

class LocalProfile {
  final String name;
  final String role;
  final String city;
  final String phone;

  const LocalProfile({
    required this.name,
    required this.role,
    required this.city,
    required this.phone,
  });
}

const List<LocalProfile> localProfiles = [
  LocalProfile(name: "Abdul Wali Khan", role: "Khyber Traders — Peshawar", city: "Peshawar, KP", phone: "+92 301 2345671"),
  LocalProfile(name: "Fazal-e-Rabbi Mehsud", role: "Waziristan Tech Solutions", city: "Wana, South Waziristan", phone: "+92 333 4455672"),
  LocalProfile(name: "Sardar Ali Yousafzai", role: "Yousafzai & Sons Enterprises", city: "Mingora, Swat", phone: "+92 345 6677889"),
  LocalProfile(name: "Naimatullah Khan Afridi", role: "Bara Bazaar Traders", city: "Landi Kotal, Khyber", phone: "+92 312 9988776"),
  LocalProfile(name: "Bakht Zada Wazir", role: "Frontier Textiles Co.", city: "Bannu, KP", phone: "+92 336 1122334"),
  LocalProfile(name: "Rahimdad Mohmand", role: "Mohmand Agro Industries", city: "Ghalanai, Mohmand", phone: "+92 344 5566778"),
  LocalProfile(name: "Shahzad Gul Kakar", role: "Kohat Steel Works", city: "Kohat, KP", phone: "+92 320 8899001"),
  LocalProfile(name: "Amanullah Khattak", role: "Malakand Logistics", city: "Batkhela, Malakand", phone: "+92 315 2233445"),
  LocalProfile(name: "Zar Wali Marwat", role: "Marwat Trading House", city: "Lakki Marwat, KP", phone: "+92 302 7788990"),
  LocalProfile(name: "Habibullah Chitrali", role: "Chitrali Handicrafts Guild", city: "Chitral, KP", phone: "+92 348 3344556"),
];

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  List<dynamic> users = [];
  bool isLoading = true;
  String errorMessage = '';

  final List<List<Color>> avatarGradients = [
    [const Color(0xFF6C63FF), const Color(0xFF8B7FFF)],
    [const Color(0xFFFF6B6B), const Color(0xFFFF9F9F)],
    [const Color(0xFF00B4A6), const Color(0xFF4ECDC4)],
    [const Color(0xFFFF9F45), const Color(0xFFFFC371)],
    [const Color(0xFF5B86E5), const Color(0xFF36D1DC)],
  ];

  @override
  void initState() {
    super.initState();
    fetchUsers();
  }

  Future<void> fetchUsers() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/users'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as List<dynamic>;
        setState(() {
          users = data;
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = 'Server error: ${response.statusCode}';
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load contacts. Check your internet connection.';
        isLoading = false;
      });
    }
  }

  LocalProfile _profileFor(int index) => localProfiles[index % localProfiles.length];

  String _initials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return parts.isNotEmpty ? parts[0][0].toUpperCase() : '?';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            pinned: true,
            elevation: 0,
            backgroundColor: const Color(0xFFF4F5F9),
            surfaceTintColor: Colors.transparent,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
              title: const Text(
                'Contactly',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 22,
                  color: Color(0xFF1A1A2E),
                ),
              ),
            ),
            actions: [
              Container(
                margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: IconButton(
                  icon: const Icon(Icons.refresh_rounded, color: Color(0xFF6C63FF)),
                  onPressed: fetchUsers,
                  tooltip: 'Refresh',
                ),
              ),
            ],
          ),
          _buildBodySliver(),
        ],
      ),
    );
  }

  Widget _buildBodySliver() {
    if (isLoading) {
      return const SliverFillRemaining(
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF6C63FF)),
        ),
      );
    }

    if (errorMessage.isNotEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.wifi_off_rounded, color: Colors.redAccent, size: 56),
                const SizedBox(height: 12),
                Text(
                  errorMessage,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Color(0xFF444444)),
                ),
                const SizedBox(height: 18),
                ElevatedButton.icon(
                  onPressed: fetchUsers,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Try Again'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    elevation: 0,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return SliverToBoxAdapter(
      child: RefreshIndicator(
        onRefresh: fetchUsers,
        color: const Color(0xFF6C63FF),
        child: SizedBox(
          height: MediaQuery.of(context).size.height,
          child: ListView.builder(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            itemCount: users.length,
            itemBuilder: (context, index) {
              final profile = _profileFor(index);
              final gradient = avatarGradients[index % avatarGradients.length];

              return Container(
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Material(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(24),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(24),
                    onTap: () {},
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: gradient,
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: gradient[0].withOpacity(0.35),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Center(
                              child: Text(
                                _initials(profile.name),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  profile.name,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1A1A2E),
                                    height: 1.2,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  profile.role,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: gradient[0],
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                _infoRow(Icons.location_on_rounded, profile.city, const Color(0xFFFF6B6B)),
                                const SizedBox(height: 6),
                                _infoRow(Icons.phone_rounded, profile.phone, const Color(0xFF00B4A6)),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          Icon(
                            Icons.chevron_right_rounded,
                            color: Colors.grey[350],
                            size: 26,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String text, Color iconColor) {
    return Row(
      children: [
        Icon(icon, size: 15, color: iconColor),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 13, color: Color(0xFF666666)),
          ),
        ),
      ],
    );
  }
}