import 'package:flutter/material.dart';

class RequestSupportScreen extends StatefulWidget {
  const RequestSupportScreen({super.key});

  @override
  State<RequestSupportScreen> createState() => _RequestSupportScreenState();
}

class _RequestSupportScreenState extends State<RequestSupportScreen>
    with SingleTickerProviderStateMixin {
  // THE DEADLY PALETTE
  final Color bgColor = const Color(0xFF000000);
  final Color wineRed = const Color(0xFF72011C);
  final Color magentaHot = const Color(0xFFFF007F);
  final Color cardGrey = const Color(0xFF0D0D0D);

  String _selectedType = "MEAL AID";

  // Logic: Set fixed costs based on your requirements
  int get _currentCost => _selectedType == "EMERGENCY" ? 100 : 50;

  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new,
              color: Colors.white, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          children: [
            const Text("SIGNAL TRANSMISSION",
                style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 3)),
            Text("ENCRYPTED PROTOCOL",
                style: TextStyle(
                    fontSize: 8,
                    color: magentaHot,
                    fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionLabel("01. SELECT AID PROTOCOL"),
            const SizedBox(height: 16),
            _buildAidTypeGrid(),
            const SizedBox(height: 32),

            _sectionLabel("02. LIVE RADAR SCAN"),
            const SizedBox(height: 16),
            _buildMapRadar(),

            const SizedBox(height: 32),
            _sectionLabel("03. ENCRYPTED MESSAGE"),
            const SizedBox(height: 16),
            _buildInputArea(),

            const SizedBox(height: 32),
            _sectionLabel("04. TRANSACTION SUMMARY"),
            const SizedBox(height: 16),
            _buildBillingCard(), // REPLACED SLIDER WITH BILLING CARD

            const SizedBox(height: 48),
            _buildSubmitButton(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(String text) {
    return Row(
      children: [
        Container(width: 4, height: 12, color: wineRed),
        const SizedBox(width: 8),
        Text(text,
            style: TextStyle(
                color: Colors.white.withOpacity(0.9),
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 2)),
      ],
    );
  }

  Widget _buildAidTypeGrid() {
    List<Map<String, dynamic>> types = [
      {"label": "MEAL AID", "icon": Icons.fastfood_outlined},
      {"label": "EMERGENCY", "icon": Icons.health_and_safety_outlined},
    ];

    return Row(
      children: types.map((type) {
        bool isSelected = _selectedType == type['label'];
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _selectedType = type['label']),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 24),
              decoration: BoxDecoration(
                color: isSelected ? wineRed.withOpacity(0.2) : cardGrey,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: isSelected ? magentaHot : Colors.white10,
                    width: 1.5),
              ),
              child: Column(
                children: [
                  Icon(type['icon'],
                      color: isSelected ? magentaHot : Colors.white24,
                      size: 28),
                  const SizedBox(height: 12),
                  Text(type['label'],
                      style: TextStyle(
                          color: isSelected ? Colors.white : Colors.white24,
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1)),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMapRadar() {
    String mapImage = _selectedType == "EMERGENCY"
        ? 'assets/radar_hospital.jpeg'
        : 'assets/radar_ngo.jpeg';

    return Container(
      height: 240,
      width: double.infinity,
      decoration: BoxDecoration(
        color: cardGrey,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: wineRed.withOpacity(0.5)),
        image: DecorationImage(
          image: AssetImage(mapImage),
          fit: BoxFit.cover,
          colorFilter:
              ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.darken),
        ),
      ),
      child: Stack(
        children: [
          Center(
            child: FadeTransition(
              opacity: _pulseController.drive(Tween(begin: 0.1, end: 0.5)),
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: magentaHot, width: 1),
                ),
              ),
            ),
          ),
          Positioned(
            top: 20,
            left: 20,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: Colors.white10)),
              child: Row(
                children: [
                  const Icon(Icons.gps_fixed, color: Colors.green, size: 10),
                  const SizedBox(width: 8),
                  Text(
                      _selectedType == "EMERGENCY"
                          ? "HOSPITAL_UPLINK_READY"
                          : "NGO_NODES_IDENTIFIED",
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'monospace')),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      decoration: BoxDecoration(
          color: cardGrey,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withOpacity(0.05))),
      child: TextField(
        maxLines: 4,
        style: const TextStyle(color: Colors.white, fontSize: 14),
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.all(20),
          hintText: "Enter signal payload details...",
          hintStyle: const TextStyle(color: Colors.white24),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildBillingCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
          color: cardGrey,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: wineRed.withOpacity(0.3))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("PROTOCOL FEE",
                  style: TextStyle(
                      color: Colors.white38,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1)),
              const SizedBox(height: 8),
              Text("$_currentCost CREDITS",
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w900)),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: wineRed.withOpacity(0.1), shape: BoxShape.circle),
            child:
                Icon(Icons.account_balance_wallet_outlined, color: magentaHot),
          )
        ],
      ),
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      width: double.infinity,
      height: 70,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
                color: wineRed.withOpacity(0.3),
                blurRadius: 20,
                spreadRadius: -5)
          ]),
      child: ElevatedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            backgroundColor: wineRed,
            behavior: SnackBarBehavior.floating,
            content: Text("SIGNAL BROADCASTED: -$_currentCost CR DEDUCTED"),
          ));
          Navigator.pop(context);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: wineRed,
          foregroundColor: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          elevation: 0,
        ),
        child: const Text("INITIALIZE BROADCAST",
            style: TextStyle(
                fontWeight: FontWeight.w900, fontSize: 13, letterSpacing: 2)),
      ),
    );
  }
}
