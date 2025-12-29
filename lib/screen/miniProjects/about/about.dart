import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

// UNCOMMENT YOUR IMPORT HERE
import '../../../consts/data.dart';

// Placeholder for the 'introduction' variable if you don't have the file loaded while testing
// const String introduction = "I am a passionate developer with a knack for building beautiful and functional mobile applications. With over 5 years of experience in Flutter, I enjoy solving complex problems and delivering high-quality code.";

class AboutMe extends StatefulWidget {
  const AboutMe({super.key});

  @override
  State<AboutMe> createState() => _AboutMeState();
}

class _AboutMeState extends State<AboutMe> {
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    // Define a consistent color palette
    final colorScheme = Theme.of(context).colorScheme;
    final primaryColor = const Color(0xFF2A2D3E); // Dark elegant blue/grey
    final accentColor = const Color(0xFF6C63FF); // Modern purple/blue accent

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD), // Very light grey/white
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // 1. ADVANCED HEADER WITH PARALLAX FEEL
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: primaryColor,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [primaryColor, const Color(0xFF1F1F2E)],
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      // Animated Avatar with Ripple Effect
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white24, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: accentColor.withOpacity(0.3),
                              blurRadius: 20,
                              spreadRadius: 5,
                            )
                          ],
                        ),
                        child: const CircleAvatar(
                          radius: 60,
                          // Replace with actual image
                          backgroundImage:
                              AssetImage('assets/images/profile_image.png'),
                          backgroundColor: Colors.grey,
                        ),
                      )
                          .animate()
                          .scale(duration: 600.ms, curve: Curves.easeOutBack)
                          .shimmer(
                              delay: 400.ms,
                              duration: 1200.ms,
                              color: Colors.white54),

                      const SizedBox(height: 15),

                      Text(
                        "Adeniyi Emmanuel",
                        style: GoogleFonts.poppins(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1.1,
                        ),
                      ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.3),

                      Text(
                        "Senior Flutter Developer | Cybersecurity Analyst",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: Colors.white70,
                        ),
                      ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.3),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // 2. BODY CONTENT
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Social / Action Buttons Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildSocialButton(
                        Icons.mail_outline,
                        "Contact",
                        "https://mail.google.com/mail/?view=cm&fs=1&to=AdeniyiEmmanuel000@gmail.com&su=Subject&body=Body%20text",
                      ),
                      _buildSocialButton(
                        Icons.code,
                        "GitHub",
                        "https://github.com/Adeniyi8004",
                      ),
                      _buildSocialButton(
                        Icons.link,
                        "LinkedIn",
                        "https://www.linkedin.com/in/emmanuel-adeniyi-b48812239/",
                      ),
                    ]
                        .animate(interval: 100.ms) // Stagger the buttons
                        .fade(duration: 600.ms)
                        .slideX(begin: -0.2, curve: Curves.easeOut),
                  ),

                  const SizedBox(height: 30),

                  // Quick Stats Row
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        )
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStatItem("5+", "Years Exp"),
                        _buildVerticalDivider(),
                        _buildStatItem("20+", "Projects"),
                        _buildVerticalDivider(),
                        _buildStatItem("100%", "Clients"),
                      ],
                    ),
                  )
                      .animate()
                      .fadeIn(delay: 600.ms)
                      .moveY(begin: 20, curve: Curves.easeOut),

                  const SizedBox(height: 30),

                  // Introduction Section
                  Text(
                    "About Me",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF2A2D3E),
                    ),
                  ).animate().fadeIn(delay: 800.ms),

                  const SizedBox(height: 15),

                  Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(4),
                        bottomLeft: Radius.circular(4),
                        topRight: Radius.circular(20),
                        bottomRight: Radius.circular(20),
                      ),
                      border: Border(
                          left: BorderSide(color: accentColor, width: 4)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Text(
                      introduction, // Using your variable
                      style: GoogleFonts.openSans(
                        fontSize: 16,
                        height: 1.6,
                        color: Colors.black87,
                      ),
                    ),
                  ).animate().fadeIn(delay: 1000.ms).slideX(begin: 0.1),

                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Helper Widget for Social Buttons
  Widget _buildSocialButton(IconData icon, String label, String link) {
    return Column(
      children: [
        GestureDetector(
          onTap: () async {
            Uri url = Uri.parse(link);
            if (await canLaunchUrl(url)) {
              await launchUrl(url, mode: LaunchMode.externalApplication);
            } else {
              print('Could not launch $url');
            }
          },
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Icon(icon, color: const Color(0xFF6C63FF), size: 28),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  // Helper Widget for Stats
  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF2A2D3E),
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: Colors.grey[500],
          ),
        ),
      ],
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      height: 30,
      width: 1,
      color: Colors.grey[300],
    );
  }
}
