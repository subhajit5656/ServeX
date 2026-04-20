import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  final Color bgColor = const Color(0xFF000000);
  final Color wineRed = const Color(0xFF72011C);
  final Color magentaHot = const Color(0xFFFF007F);
  final Color cardGrey = const Color(0xFF0D0D0D);
  final Color crispWhite = const Color(0xFFFFFFFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            backgroundColor: bgColor,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: _buildGlowHeader(),
            ),
          ),

          // PROFILE DETAILS
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  _buildStatRow(),
                  const SizedBox(height: 40),
                  _sectionLabel("IDENTIFICATION DETAILS"),
                  _buildDetailTile(Icons.school_outlined, "INSTITUTION",
                      "Lovely Professional University"),
                  _buildDetailTile(
                      Icons.badge_outlined, "STUDENT ID", "SVX-2026-9482"),
                  _buildDetailTile(Icons.location_on_outlined, "CURRENT HUB",
                      "Hostel Block B, Room 402"),
                  _buildDetailTile(
                      Icons.code_rounded, "PROGRAM", "B.Tech Computer Science"),
                  const SizedBox(height: 40),
                  _sectionLabel("SYSTEM SETTINGS"),
                  _buildDetailTile(Icons.shield_moon_outlined, "SECURITY",
                      "ELITE Protocol Active"),
                  _buildDetailTile(Icons.wallet_membership_outlined, "BILLING",
                      "Meal Credits Linked"),
                  const SizedBox(height: 60),
                  _buildLogoutButton(context),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlowHeader() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [wineRed.withOpacity(0.8), bgColor],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 40),
          // NEON AVATAR
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                    color: magentaHot.withOpacity(0.4),
                    blurRadius: 30,
                    spreadRadius: 2),
              ],
              border: Border.all(color: magentaHot, width: 2),
            ),
            child: const CircleAvatar(
              radius: 55,
              backgroundColor: Color(0xFF1A1A1A),
              backgroundImage: AssetImage('assets/profile_pic.jpeg'),
              child: Icon(Icons.person, color: Colors.white10, size: 40),
            ),
          ),
          const SizedBox(height: 20),
          Text("SUBHAJIT DEBBARMA",
              style: TextStyle(
                  color: crispWhite,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: magentaHot.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: magentaHot.withOpacity(0.5)),
            ),
            child: Text("RANK #12 • ELITE SURVIVOR",
                style: TextStyle(
                    color: magentaHot,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.5)),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow() {
    return Row(
      // mainAxisAlignment becomes less important with Expanded,
      // but we'll keep it for structure.
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: _statCard("STATUS", "A", Icons.auto_graph_rounded),
        ),
        const SizedBox(width: 8), // This adds the gap between the cards
        Expanded(
          child: _statCard("GIGS", "14", Icons.bolt),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _statCard("CREDITS", "240", Icons.account_balance_wallet),
        ),
      ],
    );
  }

  Widget _statCard(String label, String val, IconData icon) {
    return Container(
      width: 105,
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: cardGrey,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white24, size: 18),
          const SizedBox(height: 12),
          Text(val,
              style: TextStyle(
                  color: crispWhite,
                  fontSize: 20,
                  fontWeight: FontWeight.w900)),
          Text(label,
              style: const TextStyle(
                  color: Colors.white38,
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1)),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 16),
      child: Text(text,
          style: TextStyle(
              color: wineRed,
              fontSize: 11,
              fontWeight: FontWeight.w900,
              letterSpacing: 2)),
    );
  }

  Widget _buildDetailTile(IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardGrey,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: magentaHot.withOpacity(0.7), size: 20),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(
                      color: Colors.white24,
                      fontSize: 9,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(value,
                  style: TextStyle(
                      color: crispWhite.withOpacity(0.9),
                      fontSize: 13,
                      fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          border: Border.all(color: wineRed),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Text("TERMINATE SESSION",
              style: TextStyle(
                  color: wineRed,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 3,
                  fontSize: 11)),
        ),
      ),
    );
  }
}
