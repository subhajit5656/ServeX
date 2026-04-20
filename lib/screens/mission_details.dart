import 'package:flutter/material.dart';

class MissionDetailsScreen extends StatelessWidget {
  final String title;
  final String reward;
  final String tag;

  const MissionDetailsScreen(
      {super.key,
      required this.title,
      required this.reward,
      required this.tag});

  final Color bgColor = const Color(0xFF000000);
  final Color wineRed = const Color(0xFF72011C);
  final Color magentaHot = const Color(0xFFFF007F);
  final Color cardGrey = const Color(0xFF0D0D0D);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _tagWidget(),
                  const SizedBox(height: 16),
                  Text(title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w900)),
                  const SizedBox(height: 32),
                  _buildSectionTitle("MISSION BRIEF"),
                  const Text(
                    "Analyze and debug a Python-based authentication script. Ensure all environment variables are masked and the encryption logic follows AES-256 standards. Peer-review is required before credit release.",
                    style: TextStyle(
                        color: Colors.white70, fontSize: 14, height: 1.6),
                  ),
                  const SizedBox(height: 32),
                  _buildSectionTitle("REQUIREMENTS"),
                  _requirementRow("Proficiency in Python 3.x"),
                  _requirementRow("Understanding of JWT & OAuth"),
                  _requirementRow("LPU Technical Verified Status"),
                  const SizedBox(height: 40),
                  _buildSecureAction(context),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 200,
      backgroundColor: wineRed,
      leading: const BackButton(color: Colors.white),
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [wineRed, Colors.black],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("BOUNTY REWARD",
                    style: TextStyle(
                        color: Colors.white60,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2)),
                Text("$reward CR",
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 48,
                        fontWeight: FontWeight.w900)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tagWidget() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
          color: magentaHot.withOpacity(0.2),
          borderRadius: BorderRadius.circular(8)),
      child: Text(tag,
          style: TextStyle(
              color: magentaHot,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1)),
    );
  }

  Widget _buildSectionTitle(String t) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(t,
          style: TextStyle(
              color: wineRed,
              fontSize: 12,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5)),
    );
  }

  Widget _requirementRow(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        children: [
          Icon(Icons.check_circle_outline, color: magentaHot, size: 16),
          const SizedBox(width: 12),
          Text(text,
              style: const TextStyle(color: Colors.white54, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _buildSecureAction(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
          color: cardGrey,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white10)),
      child: ElevatedButton(
        onPressed: () {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
                backgroundColor: wineRed,
                content: const Text("CONTRACT SECURED. CHECK COMMAND CENTER.")),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: wineRed,
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: const Text("ACCEPT CONTRACT",
            style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2)),
      ),
    );
  }
}
