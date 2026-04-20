import 'package:flutter/material.dart';

class AdoptADreamScreen extends StatelessWidget {
  const AdoptADreamScreen({super.key});

  // THE ELITE PALETTE
  final Color bgColor = const Color(0xFF000000);
  final Color wineRed = const Color(0xFF72011C);
  final Color magentaHot = const Color(0xFFFF007F);
  final Color cardGrey = const Color(0xFF0D0D0D);
  final Color successGreen = const Color(0xFF00FF88);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        centerTitle: true,
        title: Column(
          children: [
            const Text("RESCUE PROTOCOL: ACTIVE",
                style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 3)),
            Text("VERIFIED CAMPUS REQUESTS",
                style: TextStyle(
                    fontSize: 8,
                    color: successGreen,
                    fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        children: [
          _buildMissionHeader("PRIORITY 01: CIVIL SERVICES"),
          _buildDreamCard(
            name: "Rahul Sharma",
            imagePath: "assets/rahul.jpeg",
            id: "LPU-2024-9412",
            need: "UPSC Coaching Fees",
            description:
                "Final year student with 9.2 CGPA. Needs support for GS Prelims coaching at Vision IAS. Total focus on CSE 2027.",
            progress: 0.45,
            target: "85,000",
            categoryIcon: Icons.menu_book_rounded,
          ),
          const SizedBox(height: 24),
          _buildMissionHeader("PRIORITY 02: TECHNICAL HARDWARE"),
          _buildDreamCard(
            name: "Sakshi ",
            imagePath: "assets/sakshi.jpeg",
            id: "LPU-2025-1022",
            need: "Laptop",
            description:
                "Exceptional Flutter dev. Working on a local startup. Her current system is dead; needs a reliable machine to finish the project.",
            progress: 0.65,
            target: "1,20,000",
            categoryIcon: Icons.laptop_mac_rounded,
          ),
          const SizedBox(height: 24),
          _buildMissionHeader("PRIORITY 03: GOVT EXAMS"),
          _buildDreamCard(
            name: "Harsh Verma",
            imagePath: "assets/harsh.jpeg",
            id: "LPU-2024-8831",
            need: "SSC CGL Study Material",
            description:
                "Needs specific books for Quant and English. Family is under financial strain due to medical bills.",
            progress: 0.15,
            target: "12,000",
            categoryIcon: Icons.history_edu_rounded,
          ),
          const SizedBox(height: 40),
          _buildSecurityStamp(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildMissionHeader(String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(label,
          style: TextStyle(
              color: wineRed,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 2)),
    );
  }

  Widget _buildDreamCard({
    required String name,
    required String imagePath,
    required String id,
    required String need,
    required String description,
    required double progress,
    required String target,
    required IconData categoryIcon,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardGrey,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 28, // Slightly bigger for visibility
                    backgroundColor: const Color(0xFF1A1A1A),
                    backgroundImage: AssetImage(imagePath),
                    child: const Icon(Icons.person,
                        color: Colors.white10, size: 20), // Fallback
                  ),
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                        color: successGreen, shape: BoxShape.circle),
                    child: const Icon(Icons.verified,
                        color: Colors.black, size: 10),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name.toUpperCase(),
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w900)),
                    Text("VERIFIED ID: $id",
                        style: const TextStyle(
                            color: Colors.white24,
                            fontSize: 9,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                    color: wineRed, borderRadius: BorderRadius.circular(6)),
                child: const Text("URGENT",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.w900)),
              )
            ],
          ),
          const SizedBox(height: 20),
          Text(need,
              style: TextStyle(
                  color: magentaHot,
                  fontSize: 16,
                  fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Text(description,
              style: const TextStyle(
                  color: Colors.white70, fontSize: 12, height: 1.4)),
          const SizedBox(height: 24),

          // PROGRESS TRACKER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("RAISED: ${(progress * 100).toInt()}%",
                  style: TextStyle(
                      color: successGreen,
                      fontSize: 10,
                      fontWeight: FontWeight.bold)),
              Text("TARGET: $target CR",
                  style: const TextStyle(
                      color: Colors.white24,
                      fontSize: 10,
                      fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: Colors.white10,
              valueColor: AlwaysStoppedAnimation<Color>(magentaHot),
            ),
          ),
          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text("ADOPT THIS DREAM",
                  style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 11,
                      letterSpacing: 1)),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSecurityStamp() {
    return Column(
      children: [
        Icon(Icons.gpp_good_outlined,
            color: successGreen.withOpacity(0.3), size: 30),
        const SizedBox(height: 12),
        const Text("SERVEX ZERO-FRAUD GUARANTEE",
            style: TextStyle(
                color: Colors.white24,
                fontSize: 9,
                fontWeight: FontWeight.bold,
                letterSpacing: 2)),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 40, vertical: 8),
          child: Text(
            "All beneficiaries have submitted proof of income, academic records, and university ID. Funds are transferred directly to service providers where possible.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white10, fontSize: 8),
          ),
        ),
      ],
    );
  }
}
