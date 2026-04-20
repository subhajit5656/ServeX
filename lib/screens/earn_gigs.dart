import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: EarnGigsScreen(),
  ));
}

// --- MISSION DETAILS SCREEN (The Contract Page) ---
class MissionDetailsScreen extends StatelessWidget {
  final String title;
  final String reward;
  final String tag;

  const MissionDetailsScreen(
      {super.key,
      required this.title,
      required this.reward,
      required this.tag});

  @override
  Widget build(BuildContext context) {
    const Color bgColor = Color(0xFF000000);
    const Color wineRed = Color(0xFF72011C);
    const Color magentaHot = Color(0xFFFF007F);
    const Color cardGrey = Color(0xFF0D0D0D);

    return Scaffold(
      backgroundColor: bgColor,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            backgroundColor: bgColor,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [wineRed, bgColor],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("TOTAL REWARD",
                          style: TextStyle(
                              color: Colors.white60,
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2)),
                      const SizedBox(height: 8),
                      Text("$reward CR",
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 44,
                              fontWeight: FontWeight.w900)),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                        color: magentaHot.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: magentaHot.withOpacity(0.3))),
                    child: Text(tag,
                        style: const TextStyle(
                            color: magentaHot,
                            fontSize: 9,
                            fontWeight: FontWeight.w900)),
                  ),
                  const SizedBox(height: 16),
                  Text(title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w900)),
                  const SizedBox(height: 32),
                  const Text("MISSION BRIEF",
                      style: TextStyle(
                          color: wineRed,
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.5)),
                  const SizedBox(height: 12),
                  const Text(
                    "This objective requires professional execution. Analyze the requirements and submit proof of completion via the Command Center once finalized. Late submissions will result in bounty forfeiture.",
                    style: TextStyle(
                        color: Colors.white70, fontSize: 14, height: 1.6),
                  ),
                  const SizedBox(height: 80),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(
                          context, true); // Return true to indicate success
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      decoration: BoxDecoration(
                        color: wineRed,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                              color: wineRed.withOpacity(0.4), blurRadius: 20)
                        ],
                      ),
                      child: const Center(
                        child: Text("SECURE CONTRACT",
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 2)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

// --- MAIN EARN GIGS SCREEN ---
class EarnGigsScreen extends StatefulWidget {
  const EarnGigsScreen({super.key});

  @override
  State<EarnGigsScreen> createState() => _EarnGigsScreenState();
}

class _EarnGigsScreenState extends State<EarnGigsScreen> {
  final Color bgColor = const Color(0xFF000000);
  final Color wineRed = const Color(0xFF72011C);
  final Color magentaHot = const Color(0xFFFF007F);
  final Color cardGrey = const Color(0xFF0D0D0D);
  final Color crispWhite = const Color(0xFFFFFFFF);
  final Color muteGrey = const Color(0xFF404040);

  String _selectedCategory = "ALL";

  final List<Map<String, dynamic>> _allMissions = [
    {
      "title": "Code Review: Python",
      "tag": "TECH",
      "reward": "150",
      "time": "45m",
      "diff": "Hard",
      "isHot": true
    },
    {
      "title": "Campus Delivery",
      "tag": "LOGISTICS",
      "reward": "60",
      "time": "15m",
      "diff": "Easy",
      "isHot": false
    },
    {
      "title": "UI Design: Profile",
      "tag": "CREATIVE",
      "reward": "200",
      "time": "1h",
      "diff": "Medium",
      "isHot": true
    },
    {
      "title": "Library Logistics",
      "tag": "LOGISTICS",
      "reward": "80",
      "time": "30m",
      "diff": "Easy",
      "isHot": false
    },
    {
      "title": "Debug: Flutter Auth",
      "tag": "TECH",
      "reward": "300",
      "time": "2h",
      "diff": "Hard",
      "isHot": true
    },
    {
      "title": "Event Photography",
      "tag": "CREATIVE",
      "reward": "250",
      "time": "3h",
      "diff": "Medium",
      "isHot": false
    },
    {
      "title": "Hostel Move Assist",
      "tag": "LOGISTICS",
      "reward": "120",
      "time": "40m",
      "diff": "Medium",
      "isHot": false
    },
    {
      "title": "Logo Design: ServeX",
      "tag": "CREATIVE",
      "reward": "180",
      "time": "2h",
      "diff": "Hard",
      "isHot": true
    },
  ];

  List<Map<String, dynamic>> get _filteredMissions {
    if (_selectedCategory == "ALL") return _allMissions;
    return _allMissions.where((m) => m['tag'] == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: _buildAppBar(context),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildMarketHeader(),
          _buildCategoryScroller(),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
            child: Text('ACTIVE BOUNTIES: $_selectedCategory',
                style: const TextStyle(
                    color: Colors.white38,
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2)),
          ),
          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: _filteredMissions.length,
              itemBuilder: (context, index) {
                final mission = _filteredMissions[index];
                return _buildMissionCard(mission);
              },
            ),
          ),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: bgColor,
      elevation: 0,
      leading: IconButton(
        icon:
            const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 18),
        onPressed: () {
          if (Navigator.canPop(context)) Navigator.pop(context);
        },
      ),
      title: const Text('MISSION BOARD',
          style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w900,
              letterSpacing: 2)),
    );
  }

  Widget _buildMarketHeader() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
            colors: [wineRed, const Color(0xFF2E000B)],
            begin: Alignment.topLeft),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('TOTAL BOUNTY POOL',
              style: TextStyle(
                  color: Colors.white54,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5)),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text('5,450',
                  style: TextStyle(
                      color: crispWhite,
                      fontSize: 40,
                      fontWeight: FontWeight.w900)),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Text('CREDITS',
                    style: TextStyle(
                        color: magentaHot,
                        fontSize: 12,
                        fontWeight: FontWeight.w900)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryScroller() {
    final List<String> categories = ["ALL", "TECH", "LOGISTICS", "CREATIVE"];
    return SizedBox(
      height: 38,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 20),
        itemCount: categories.length,
        itemBuilder: (context, i) {
          bool isActive = _selectedCategory == categories[i];
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = categories[i]),
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: isActive ? magentaHot : cardGrey,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                    color: isActive ? Colors.transparent : Colors.white10),
              ),
              alignment: Alignment.center,
              child: Text(categories[i],
                  style: TextStyle(
                      color: crispWhite,
                      fontSize: 10,
                      fontWeight: FontWeight.w900)),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMissionCard(Map<String, dynamic> mission) {
    bool isHot = mission['isHot'];
    return GestureDetector(
      onTap: () async {
        // NAVIGATE TO DETAILS
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MissionDetailsScreen(
              title: mission['title'],
              reward: mission['reward'],
              tag: mission['tag'],
            ),
          ),
        );
        // If they "Secured" it on the next page, show the success snackbar here
        if (result == true) {
          _showApplicationSuccess(mission['title']);
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: cardGrey,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
              color: isHot ? wineRed.withOpacity(0.5) : Colors.white10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(mission['tag'],
                    style: TextStyle(
                        color: isHot ? magentaHot : muteGrey,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1)),
                if (isHot) Icon(Icons.bolt, color: magentaHot, size: 16),
              ],
            ),
            const SizedBox(height: 12),
            Text(mission['title'],
                style: TextStyle(
                    color: crispWhite,
                    fontSize: 19,
                    fontWeight: FontWeight.w900)),
            const SizedBox(height: 16),
            Row(
              children: [
                _missionInfo(Icons.timer_outlined, mission['time']),
                const SizedBox(width: 16),
                _missionInfo(Icons.bar_chart_rounded, mission['diff']),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${mission['reward']} CR',
                    style: TextStyle(
                        color: crispWhite,
                        fontSize: 22,
                        fontWeight: FontWeight.w900)),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                      color: wineRed, borderRadius: BorderRadius.circular(12)),
                  child: const Text('VIEW',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 11)),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _missionInfo(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.white24, size: 14),
        const SizedBox(width: 6),
        Text(text,
            style: const TextStyle(
                color: Colors.white38,
                fontSize: 12,
                fontWeight: FontWeight.bold)),
      ],
    );
  }

  void _showApplicationSuccess(String missionName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: cardGrey,
        duration: const Duration(seconds: 4),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: BorderSide(color: wineRed, width: 1)),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(20),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.verified_user, color: magentaHot, size: 20),
                const SizedBox(width: 10),
                const Text('CONGRATULATIONS!',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1)),
              ],
            ),
            const SizedBox(height: 6),
            Text(
                'Successfully applied for "$missionName". We will update you shortly via the Command Center.',
                style: const TextStyle(color: Colors.white70, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
