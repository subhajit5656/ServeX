import 'package:flutter/material.dart';

class SubmitProofScreen extends StatefulWidget {
  final String missionTitle;
  final String reward;

  const SubmitProofScreen(
      {super.key, required this.missionTitle, required this.reward});

  @override
  State<SubmitProofScreen> createState() => _SubmitProofScreenState();
}

class _SubmitProofScreenState extends State<SubmitProofScreen> {
  final Color bgColor = const Color(0xFF000000);
  final Color wineRed = const Color(0xFF72011C);
  final Color magentaHot = const Color(0xFFFF007F);
  final Color cardGrey = const Color(0xFF0D0D0D);

  bool _isUploading = false;

  void _handleSubmission() async {
    setState(() => _isUploading = true);

    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: wineRed,
          content: Text("PROOF SUBMITTED. VERIFYING ${widget.reward} CR..."),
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
        title: const Text("SUBMIT PROOF",
            style: TextStyle(
                fontSize: 14, fontWeight: FontWeight.w900, letterSpacing: 2)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.missionTitle.toUpperCase(),
                style: TextStyle(
                    color: magentaHot,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1)),
            const SizedBox(height: 8),
            const Text("Upload evidence to claim your credits.",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w900)),
            const SizedBox(height: 32),

            GestureDetector(
              onTap: () {},
              child: Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: cardGrey,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                      color: Colors.white10, style: BorderStyle.solid),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_a_photo_outlined, color: wineRed, size: 40),
                    const SizedBox(height: 12),
                    const Text("ATTACH SCREENSHOT / PHOTO",
                        style: TextStyle(
                            color: Colors.white38,
                            fontSize: 10,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // --- NOTES SECTION ---
            TextField(
              maxLines: 3,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Add any completion notes...",
                hintStyle: const TextStyle(color: Colors.white24),
                filled: true,
                fillColor: cardGrey,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none),
              ),
            ),

            const Spacer(),

            // --- SUBMIT BUTTON ---
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isUploading ? null : _handleSubmission,
                style: ElevatedButton.styleFrom(
                  backgroundColor: wineRed,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                child: _isUploading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2))
                    : const Text("CONFIRM COMPLETION",
                        style: TextStyle(
                            fontWeight: FontWeight.w900, letterSpacing: 1)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
