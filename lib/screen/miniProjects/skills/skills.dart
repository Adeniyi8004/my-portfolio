import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

// UNCOMMENT YOUR IMPORT
import '../../../consts/data.dart';

class Skills extends StatelessWidget {
  const Skills({super.key});

  @override
  Widget build(BuildContext context) {
    // Theme colors
    final bgColor = const Color(0xFFF8F9FD);
    final headerColor = const Color(0xFF2A2D3E);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "My Arsenal",
          style: GoogleFonts.poppins(
            color: headerColor,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Technical Skills Section
              _buildSectionHeader("Technical Proficiency", Icons.code),
              const SizedBox(height: 20),

              Center(
                child: Wrap(
                  spacing: 15, // Gap between chips horizontally
                  runSpacing: 15, // Gap between lines
                  alignment: WrapAlignment.center,
                  children: List.generate(skills.length, (index) {
                    final skill = skills[index];
                    return _buildSkillChip(
                      name: skill.skillName,
                      color: skill.colorS,
                      // Pass icon if you have it in your data model, else null
                      // iconPath: skill.iconPath,
                      delay: index * 100, // Stagger effect
                    );
                  }),
                ),
              ),

              const SizedBox(height: 40),

              // Divider with style
              Divider(color: Colors.grey.withOpacity(0.2), thickness: 2),

              const SizedBox(height: 40),

              // 2. Languages Section
              _buildSectionHeader("Communication", Icons.translate),
              const SizedBox(height: 20),

              Center(
                child: Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: List.generate(languages.length, (index) {
                    final lang = languages[index];
                    return _buildLanguageChip(
                      name: lang.skillName,
                      color: lang.colorS,
                      delay: index * 100 +
                          500, // Start animating after skills are done
                    );
                  }),
                ),
              ),

              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: const Color(0xFF6C63FF), size: 24),
        const SizedBox(width: 10),
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF2A2D3E),
          ),
        ),
      ],
    ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2);
  }

  Widget _buildSkillChip(
      {required String name, required Color color, int delay = 0}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.5), width: 1.5),
        boxShadow: [
          // The "Glow" Effect based on the skill color
          BoxShadow(
            color: color.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Optional: If you had icons, they would go here
          // if (iconPath != null) ...[
          //   SvgPicture.asset(iconPath, height: 20),
          //   const SizedBox(width: 8),
          // ],
          Text(
            name,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF2A2D3E),
            ),
          ),
        ],
      ),
    )
        .animate(delay: delay.ms) // Dynamic delay for stagger
        .scale(duration: 400.ms, curve: Curves.easeOutBack) // Pop in effect
        .fadeIn(duration: 300.ms);
  }

  Widget _buildLanguageChip(
      {required String name, required Color color, int delay = 0}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        // Different style for languages: Filled background (light)
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(30), // Pill shape
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            name,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: color.withOpacity(0.8), // Text matches color
            ),
          ),
        ],
      ),
    )
        .animate(delay: delay.ms)
        .slideY(begin: 0.5, curve: Curves.easeOut) // Slide up effect
        .fadeIn();
  }
}
