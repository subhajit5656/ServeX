import 'package:flutter/material.dart';

class ServeXLoginScreen extends StatefulWidget {
  const ServeXLoginScreen({super.key});

  @override
  State<ServeXLoginScreen> createState() => _ServeXLoginScreenState();
}

class _ServeXLoginScreenState extends State<ServeXLoginScreen>
    with TickerProviderStateMixin {
  // THE DEADLY PALETTE
  final Color bgColor = const Color(0xFF000000);
  final Color wineAccent = const Color(0xFF72011C); // Deep Wine
  final Color magentaHot = const Color(0xFFFF007F); // Hot Magenta
  final Color fieldColor = const Color(0xFF0D0D0D); // Near Black
  final Color crispWhite = const Color(0xFFFFFFFF); // Pure White
  final Color textGrey = const Color(0xFF8E8E93);

  // CONTROLLERS
  final TextEditingController _identityController = TextEditingController();
  final TextEditingController _accessController = TextEditingController();
  final ScrollController _scrollController =
      ScrollController(); // Manages background movement

  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // No explicit initialization needed for the scroll effect, handled in builder
  }

  @override
  void dispose() {
    _identityController.dispose();
    _accessController.dispose();
    _scrollController.dispose(); // Important cleanup
    super.dispose();
  }

  // Functional Sign-In Logic
  void _handleSignIn() async {
    if (_identityController.text.isEmpty || _accessController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Color(0xFF72011C),
          content: Text('C.S.R. Identity Required.',
              style: TextStyle(color: Colors.white)),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 2)); // Simulate auth
    setState(() => _isLoading = false);

    if (mounted) {
      Navigator.pushReplacementNamed(context, '/dashboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: CustomScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        slivers: [
          // --- 1. THE DYNAMIC BACKGROUND & BRANDING ---
          SliverAppBar(
            backgroundColor: Colors.black,
            expandedHeight: 280.0, // Initial height of the image/header area
            floating: false,
            pinned: true, // Header part sticks at the top
            elevation: 0,
            leading: const SizedBox.shrink(), // Hides back button if any

            // This builds the animated/moving image part
            flexibleSpace: FlexibleSpaceBar(
              collapseMode:
                  CollapseMode.parallax, // Creates the parallax movement
              titlePadding: const EdgeInsets.only(left: 24, bottom: 16),
              centerTitle: false,

              // Title "ServeX" remains pinned at the top when collapsed
              title: const Text(
                'ServeX',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -1.0,
                ),
              ),

              background: Stack(
                fit: StackFit.expand,
                children: [
                  // The Background Image (Assets)
                  Image.asset(
                    'assets/login_image.jpeg', // MATCH YOUR PUBSPEC PATH
                    fit: BoxFit.cover,
                  ),

                  // Black Overlay that Fades out as you scroll down
                  // making the image clearer.
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.9), // Dark top
                          Colors.black.withOpacity(0.3), // Clear middle
                          Colors.black
                              .withOpacity(0.9), // Dark bottom joining content
                        ],
                      ),
                    ),
                  ),

                  // Positioned Tagline that moves with the image
                  const Positioned(
                    left: 24,
                    bottom: 70,
                    child: Opacity(
                      opacity: 0.8,
                      child: Text(
                        'No student goes hungry. Period.',
                        style: TextStyle(
                          color: Color(0xFFFF007F), // Hot Magenta
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // --- 2. THE SCROLLABLE LOGIN FORM ---
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 24.0, vertical: 30.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),

                    // INPUTS - The inputDecoration now handles the focuses colors
                    _buildAnimatedItem(
                        index: 2, child: _buildLabel('EMAIL / IDENTITY')),
                    _buildAnimatedItem(
                      index: 3,
                      child: TextField(
                        controller: _identityController,
                        style: const TextStyle(color: Colors.white),
                        decoration: _inputDecoration(
                            'subha@student.lpu.in', Icons.mail_outline),
                      ),
                    ),
                    const SizedBox(height: 24),

                    _buildAnimatedItem(
                        index: 4, child: _buildLabel('ACCESS CODE')),
                    _buildAnimatedItem(
                      index: 5,
                      child: TextField(
                        controller: _accessController,
                        obscureText: _obscurePassword,
                        style: const TextStyle(color: Colors.white),
                        decoration:
                            _inputDecoration('••••••••', Icons.lock_outline)
                                .copyWith(
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off_outlined
                                  : Icons.visibility_outlined,
                              color: textGrey,
                              size: 20,
                            ),
                            onPressed: () => setState(
                                () => _obscurePassword = !_obscurePassword),
                          ),
                        ),
                      ),
                    ),

                    _buildAnimatedItem(
                      index: 6,
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            // Forgot Password logic
                          },
                          child: Text('Forgot Access Code?',
                              style: TextStyle(
                                  color: wineAccent,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // SIGN IN BUTTON
                    _buildAnimatedItem(
                      index: 7,
                      child: SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _handleSignIn,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: crispWhite,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                            elevation: 10,
                            shadowColor: wineAccent.withOpacity(0.5),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                      color: Colors.black, strokeWidth: 2))
                              : const Text('SIGN IN',
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 1.5)),
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),
                    _buildAnimatedItem(
                      index: 8,
                      child: Row(
                        children: [
                          Expanded(
                              child: Divider(
                                  color: wineAccent.withOpacity(0.3),
                                  thickness: 1)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text('OR GUEST ACCESS',
                                style: TextStyle(
                                    color: textGrey,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w900)),
                          ),
                          Expanded(
                              child: Divider(
                                  color: wineAccent.withOpacity(0.3),
                                  thickness: 1)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    _googleButton(),

                    const SizedBox(height: 40),
                    _buildAnimatedItem(
                      index: 10,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('NEW SURVIVOR? ',
                              style: TextStyle(color: textGrey, fontSize: 12)),
                          GestureDetector(
                            onTap: () {
                              // Link to registration
                            },
                            child: Text('ENROLL NOW',
                                style: TextStyle(
                                    color: magentaHot,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w900)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }

  // --- HELPER FOR TOP-TO-BOTTOM ENTRANCE ANIMATION ---
  Widget _buildAnimatedItem({required int index, required Widget child}) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 600 + (index * 100)),
      curve: Curves.easeOutQuart,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
              offset: Offset(0, -20 * (1 - value)), child: child),
        );
      },
      child: child,
    );
  }

  Widget _buildLabel(String text) => Text(text,
      style: TextStyle(
          color: textGrey,
          fontSize: 10,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.5));

  InputDecoration _inputDecoration(String hint, IconData icon) {
    return InputDecoration(
      filled: true,
      fillColor: fieldColor,
      hintText: hint,
      prefixIcon: Icon(icon, color: wineAccent, size: 20),
      hintStyle: TextStyle(color: Colors.white.withOpacity(0.1)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),

      // Focus handles the Wine/Magenta shift requested early
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide:
              BorderSide(color: magentaHot.withOpacity(0.3), width: 1.5)),
    );
  }

  Widget _googleButton() {
    return _buildAnimatedItem(
      index: 9,
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton(
          onPressed: () {
            // Placeholder for Google Sign-In Logic
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 0,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network(
                'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/120px-Google_%22G%22_logo.svg.png',
                height: 24,
                width: 24,
                errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.g_mobiledata_rounded,
                    color: Colors.black,
                    size: 30),
              ),
              const SizedBox(width: 12),
              const Text('CONTINUE WITH GOOGLE',
                  style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.0)),
            ],
          ),
        ),
      ),
    );
  }
}
