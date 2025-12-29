import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

// UNCOMMENT YOUR IMPORTS
import '../../../consts/data.dart';
import '../../../models/experience_model.dart';

class Experience extends StatelessWidget {
  const Experience({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F9FD),
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Professional Journey",
          style: GoogleFonts.poppins(
            color: const Color(0xFF2A2D3E),
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
      body: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        itemCount: jobExperiences.length,
        itemBuilder: (context, index) {
          final experience = jobExperiences[index];
          final isLast = index == jobExperiences.length - 1;

          return _TimelineItem(
            experience: experience,
            isLast: isLast,
            delay: index * 100, // Stagger animation
          );
        },
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final JobExperience experience;
  final bool isLast;
  final int delay;

  const _TimelineItem({
    required this.experience,
    required this.isLast,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    // Determine color (use experience color or fallback)
    final Color themeColor = experience.color ?? const Color(0xFF6C63FF);

    // FIXED: Replaced IntrinsicHeight with Stack to prevent overflow errors
    return Stack(
      children: [
        // 1. THE LINE (Background Layer)
        // Positioned allows it to stretch to the bottom automatically
        if (!isLast)
          Positioned(
            top: 22, // Starts right below the dot center
            bottom: 0, // Stretches to the very bottom of the item
            left: 11, // Perfectly centered (Dot width 22px / 2)
            width: 2,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    themeColor.withOpacity(0.8),
                    themeColor.withOpacity(0.1),
                  ],
                ),
              ),
            ),
          ),

        // 2. THE CONTENT (Foreground Layer)
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // The Dot Area
            Padding(
              padding: const EdgeInsets.only(top: 2), // Optical alignment
              child: Container(
                width: 22, // 16px size + 3px border * 2
                height: 22,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: themeColor, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: themeColor.withOpacity(0.3),
                      blurRadius: 8,
                      spreadRadius: 2,
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(width: 15),

            // The Content Card
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(bottom: 25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.08),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Theme(
                    // Remove default ExpansionTile borders
                    data: Theme.of(context).copyWith(
                      dividerColor: Colors.transparent,
                    ),
                    child: ExpansionTile(
                      tilePadding: const EdgeInsets.all(20),
                      childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      backgroundColor: Colors.white,
                      collapsedBackgroundColor: Colors.white,

                      // Leading accent strip inside the card
                      leading: Container(
                        width: 4,
                        height: 40,
                        decoration: BoxDecoration(
                          color: themeColor,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),

                      title: Text(
                        experience.title,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF2A2D3E),
                        ),
                      ),

                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 5),
                          Text(
                            experience.company,
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.calendar_today,
                                  size: 12, color: Colors.grey[500]),
                              const SizedBox(width: 4),
                              Text(
                                '${experience.startDate} - ${experience.endDate}',
                                style: GoogleFonts.inter(
                                    fontSize: 12, color: Colors.grey[500]),
                              ),
                            ],
                          ),
                        ],
                      ),

                      // Expanded Content (Bullet Points)
                      children: experience.bulletPoints.map((point) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 6.0),
                                child: Container(
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: themeColor.withOpacity(0.6),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  point,
                                  style: GoogleFonts.openSans(
                                    fontSize: 14,
                                    height: 1.5,
                                    color: Colors.black54,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    )
        .animate(delay: delay.ms) // Animation
        .fadeIn(duration: 500.ms)
        .slideX(begin: 0.1, duration: 500.ms, curve: Curves.easeOut);
  }
}
