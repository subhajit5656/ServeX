import 'package:flutter/material.dart';
import 'dart:async';
import 'profile.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: StudentDashboardScreen(),
  ));
}

// --- FULL SUBMIT PROOF SCREEN ---
class SubmitProofScreen extends StatefulWidget {
  final String missionTitle;
  final String reward;

  const SubmitProofScreen(
      {super.key, required this.missionTitle, required this.reward});

  @override
  State<SubmitProofScreen> createState() => _SubmitProofScreenState();
}

class _SubmitProofScreenState extends State<SubmitProofScreen> {
  bool _isUploading = false;
  final Color bgColor = const Color(0xFF000000);
  final Color wineRed = const Color(0xFF72011C);
  final Color magentaHot = const Color(0xFFFF007F);
  final Color cardGrey = const Color(0xFF0D0D0D);

  void _handleSubmission() async {
    setState(() => _isUploading = true);
    // Simulate server side verification delay
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: wineRed,
          behavior: SnackBarBehavior.floating,
          margin: const EdgeInsets.all(20),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          content: Text("PROOF SUBMITTED. VERIFYING ${widget.reward} CR...",
              style: const TextStyle(
                  fontWeight: FontWeight.w900, letterSpacing: 1)),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: () => Navigator.pop(context)),
        title: const Text("VERIFY COMPLETION",
            style: TextStyle(
                fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 2)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.missionTitle.toUpperCase(),
                style: TextStyle(
                    color: magentaHot,
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1)),
            const SizedBox(height: 8),
            const Text("Upload Evidence",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.w900)),
            const SizedBox(height: 32),

            // --- IMAGE PICKER UI ---
            Container(
              width: double.infinity,
              height: 220,
              decoration: BoxDecoration(
                  color: cardGrey,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: Colors.white10)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_a_photo_outlined, color: wineRed, size: 48),
                  const SizedBox(height: 16),
                  const Text("ATTACH COMPLETION PHOTO",
                      style: TextStyle(
                          color: Colors.white38,
                          fontSize: 10,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            const Spacer(),

            // --- FINAL SUBMISSION BUTTON ---
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isUploading ? null : _handleSubmission,
                style: ElevatedButton.styleFrom(
                    backgroundColor: wineRed,
                    padding: const EdgeInsets.symmetric(vertical: 22),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18))),
                child: _isUploading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2))
                    : const Text("SUBMIT FOR REVIEW",
                        style: TextStyle(
                            fontWeight: FontWeight.w900, letterSpacing: 2)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// --- STUDENT DASHBOARD SCREEN ---
class StudentDashboardScreen extends StatefulWidget {
  const StudentDashboardScreen({super.key});

  @override
  State<StudentDashboardScreen> createState() => _StudentDashboardScreenState();
}

class _StudentDashboardScreenState extends State<StudentDashboardScreen> {
  final Color bgColor = const Color(0xFF000000);
  final Color wineRed = const Color(0xFF72011C);
  final Color magentaHot = const Color(0xFFFF007F);
  final Color cardGrey = const Color(0xFF0D0D0D);
  final Color crispWhite = const Color(0xFFFFFFFF);
  final Color muteGrey = const Color(0xFF404040);

  int _selectedIndex = 0;
  int _secondsRemaining = 900;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted && _secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      }
    });
  }

  String _formatTime(int seconds) {
    int mins = seconds ~/ 60;
    int secs = seconds % 60;
    return '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: _buildAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildVerificationStatus(),
              const SizedBox(height: 24),
              _buildCreditSummary(),
              const SizedBox(height: 24),
              _buildActionButtons(),
              const SizedBox(height: 32),
              _buildInProgressMissions(),
              const SizedBox(height: 32),
              _buildActivePickup(),
              const SizedBox(height: 32),
              _buildMicroTasks(),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
      extendBody: true,
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: bgColor,
      elevation: 0,
      centerTitle: false,
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: wineRed, width: 2),
                boxShadow: [
                  BoxShadow(color: wineRed.withOpacity(0.3), blurRadius: 8)
                ]),
            child: CircleAvatar(
              radius: 18,
              backgroundColor: const Color(0xFF1A1A1A),
              // --- ADDED THIS LINE TO FIX THE PHOTO ---
              backgroundImage: const AssetImage('assets/profile_pic.jpeg'),
              // Fallback icon in case image doesn't load
              child: const Icon(Icons.person, color: Colors.white24, size: 20),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Subhajit Debbarma',
                  style: TextStyle(
                      color: crispWhite,
                      fontSize: 16,
                      fontWeight: FontWeight.w900)),
              Text('LPU Campus ',
                  style: TextStyle(
                      color: magentaHot,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1)),
            ],
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none, color: Colors.white),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildVerificationStatus() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardGrey,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: wineRed.withOpacity(0.4), width: 1),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('VERIFICATION:',
                  style: TextStyle(
                      color: muteGrey,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1)),
              Text('FULLY ACTIVE',
                  style: TextStyle(
                      color: magentaHot,
                      fontSize: 11,
                      fontWeight: FontWeight.w900)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildStep(Icons.person, true),
              _buildLine(true),
              _buildStep(Icons.document_scanner, true),
              _buildLine(true),
              _buildStep(Icons.verified, true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStep(IconData icon, bool done) => Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
            color: done ? wineRed : bgColor, shape: BoxShape.circle),
        child: Icon(icon, size: 12, color: done ? crispWhite : muteGrey),
      );

  Widget _buildLine(bool done) => Expanded(
        child: Container(
          height: 2,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
              gradient: LinearGradient(colors: [
            done ? wineRed : muteGrey,
            done ? magentaHot : muteGrey
          ])),
        ),
      );

  Widget _buildCreditSummary() => Row(
        children: [
          _statBox('Meal Credits', '240', true),
          const SizedBox(width: 16),
          _statBox('Dreams', '1', false),
        ],
      );

  Widget _statBox(String label, String val, bool main) => Expanded(
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: main
                ? LinearGradient(colors: [wineRed, const Color(0xFF3B000E)])
                : null,
            color: main ? null : cardGrey,
            borderRadius: BorderRadius.circular(24),
            border: main ? null : Border.all(color: wineRed.withOpacity(0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: TextStyle(
                      color: main ? Colors.white70 : muteGrey,
                      fontSize: 11,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(val,
                  style: TextStyle(
                      color: crispWhite,
                      fontSize: 28,
                      fontWeight: FontWeight.w900)),
            ],
          ),
        ),
      );

  Widget _buildActionButtons() => Row(
        children: [
          Expanded(
            child: ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/request'),
              style: ElevatedButton.styleFrom(
                  backgroundColor: crispWhite,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16))),
              child: const Text('REQUEST AID',
                  style:
                      TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, '/earn'),
              style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  side: BorderSide(color: wineRed, width: 2),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16))),
              child: Text('EARN GIGS',
                  style: TextStyle(
                      color: crispWhite,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1)),
            ),
          ),
        ],
      );

  Widget _buildInProgressMissions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('MY MISSIONS',
                style: TextStyle(
                    color: crispWhite,
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.5)),
            Text('1 ACTIVE',
                style: TextStyle(
                    color: magentaHot,
                    fontSize: 10,
                    fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: cardGrey,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: wineRed.withOpacity(0.5)),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                        color: wineRed,
                        borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.assignment_late_outlined,
                        color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Code Review: Python',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 16)),
                        Text('Deadline: 45 mins remaining',
                            style:
                                TextStyle(color: Colors.white38, fontSize: 11)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                    value: 0.7,
                    backgroundColor: Colors.white10,
                    valueColor: AlwaysStoppedAnimation<Color>(magentaHot),
                    minHeight: 6),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                      child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                              side: BorderSide(color: muteGrey),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12))),
                          child: Text('ABANDON',
                              style: TextStyle(
                                  color: muteGrey,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold)))),
                  const SizedBox(width: 12),
                  Expanded(
                      flex: 2,
                      child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                        const SubmitProofScreen(
                                            missionTitle: "Code Review: Python",
                                            reward: "150")));
                          },
                          style: ElevatedButton.styleFrom(
                              backgroundColor: crispWhite,
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12))),
                          child: const Text('SUBMIT PROOF',
                              style: TextStyle(
                                  fontWeight: FontWeight.w900, fontSize: 11)))),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActivePickup() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('ACTIVE COLLECTION',
              style: TextStyle(
                  color: crispWhite,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
                color: cardGrey,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: magentaHot.withOpacity(0.2))),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('WINE & DINE NGO',
                            style: TextStyle(
                                color: crispWhite,
                                fontWeight: FontWeight.w900,
                                fontSize: 18)),
                        const SizedBox(height: 4),
                        Text('1x Deluxe Thali (CSR)',
                            style: TextStyle(
                                color: muteGrey,
                                fontSize: 12,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const Icon(Icons.qr_code_2, color: Colors.white),
                  ],
                ),
                const SizedBox(height: 24),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  decoration: BoxDecoration(
                      gradient: LinearGradient(
                          colors: [wineRed, const Color(0xFF3B000E)]),
                      borderRadius: BorderRadius.circular(20)),
                  child: Column(
                    children: [
                      const Text('PICKUP CODE',
                          style: TextStyle(
                              color: Colors.white54,
                              fontSize: 10,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text('SVX-8492',
                          style: TextStyle(
                              color: crispWhite,
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 6)),
                      const SizedBox(height: 12),
                      Text('EXPIRES IN ${_formatTime(_secondsRemaining)}',
                          style: TextStyle(
                              color: magentaHot,
                              fontSize: 12,
                              fontWeight: FontWeight.w900)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      );

  Widget _buildMicroTasks() => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('AVAILABLE GIGS',
                  style: TextStyle(
                      color: crispWhite,
                      fontSize: 14,
                      fontWeight: FontWeight.w900)),
              Text('VIEW ALL',
                  style: TextStyle(
                      color: magentaHot,
                      fontSize: 11,
                      fontWeight: FontWeight.w900)),
            ],
          ),
          const SizedBox(height: 16),
          _taskTile('Campus Logistics', '120 Credits', false),
        ],
      );

  Widget _taskTile(String t, String s, bool h) => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
            color: cardGrey,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white10)),
        child: Row(children: [
          Icon(h ? Icons.bolt : Icons.task_alt,
              color: h ? magentaHot : crispWhite),
          const SizedBox(width: 16),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(t,
                    style: TextStyle(
                        color: crispWhite, fontWeight: FontWeight.w900)),
                Text(s, style: TextStyle(color: muteGrey, fontSize: 12))
              ])),
          const Icon(Icons.arrow_forward_ios, color: Colors.white24, size: 14)
        ]),
      );

  Widget _buildBottomNav() {
    return Container(
      // Adjust bottom padding (e.g., 30 or 40) to move it higher
      padding: const EdgeInsets.only(bottom: 30, left: 24, right: 24),
      color: Colors.transparent,
      child: Container(
        height: 64,
        decoration: BoxDecoration(
          color: cardGrey,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: wineRed.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.6),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _navIcon(Icons.grid_view_rounded, 0),
            _navIcon(Icons.flash_on_rounded, 1),
            _navIcon(Icons.handshake_rounded, 2),
            _navIcon(Icons.person_rounded, 3),
          ],
        ),
      ),
    );
  }

  Widget _navIcon(IconData icon, int i) => GestureDetector(
        onTap: () {
          setState(() => _selectedIndex = i);

          switch (i) {
            case 0:
              break; // Dashboard
            case 1:
              Navigator.pushNamed(context, '/earn');
              break;
            case 2:
              // THIS IS THE "HELP" BUTTON NOW
              Navigator.pushNamed(context, '/adopt');
              break;
            case 3:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
              break;
          }
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Icon(
            icon, // This will now automatically show the Handshake
            size: 26,
            color: _selectedIndex == i ? magentaHot : muteGrey,
          ),
        ),
      );
}
