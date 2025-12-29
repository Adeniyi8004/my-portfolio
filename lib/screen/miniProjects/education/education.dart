import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

// UNCOMMENT YOUR IMPORTS
import '../../../consts/data.dart';
import '../../../models/experience_model.dart';

class Education extends StatelessWidget {
  const Education({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F9FD),
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Academic Background",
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
        itemCount: education.length,
        itemBuilder: (context, index) {
          final eduItem = education[index];
          final isLast = index == education.length - 1;

          return _EducationTimelineItem(
            experience: eduItem,
            isLast: isLast,
            delay: index * 100,
          );
        },
      ),
    );
  }
}

class _EducationTimelineItem extends StatelessWidget {
  final JobExperience experience;
  final bool isLast;
  final int delay;

  const _EducationTimelineItem({
    required this.experience,
    required this.isLast,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    // Default color if null
    final Color themeColor = experience.color ?? const Color(0xFF6C63FF);

    return Stack(
      children: [
        // 1. TIMELINE LINE (Background Layer)
        if (!isLast)
          Positioned(
            top: 28,
            bottom: 0,
            left:
                15, // Centered under the icon circle (32px width / 2 = 16, minus line width/2)
            width: 2,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    themeColor.withOpacity(0.5),
                    themeColor.withOpacity(0.05),
                  ],
                ),
              ),
            ),
          ),

        // 2. CONTENT (Foreground Layer)
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon/Dot Section
            Padding(
              padding: const EdgeInsets.only(top: 0),
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: themeColor, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: themeColor.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    )
                  ],
                ),
                child: Center(
                  child: Icon(
                    Icons.school, // Distinct Icon for Education
                    size: 16,
                    color: themeColor,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 16),

            // Card Section
            Expanded(
              child: Container(
                margin: const EdgeInsets.only(bottom: 24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 16,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Theme(
                    data: Theme.of(context)
                        .copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      tilePadding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 8),
                      childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      backgroundColor: Colors.white,
                      collapsedBackgroundColor: Colors.white,

                      // Leading accent strip
                      leading: Container(
                        width: 4,
                        height: 40,
                        decoration: BoxDecoration(
                          color: themeColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),

                      title: Text(
                        experience.title, // Degree Title
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF2A2D3E),
                        ),
                      ),

                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 6.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              experience.company, // Institution Name
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Icon(Icons.date_range,
                                    size: 12, color: Colors.grey[500]),
                                const SizedBox(width: 4),
                                Text(
                                  '${experience.startDate} - ${experience.endDate}',
                                  style: GoogleFonts.inter(
                                      fontSize: 12,
                                      color: Colors.grey[500],
                                      fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // Content (Bullet points)
                      children: experience.bulletPoints.isNotEmpty
                          ? experience.bulletPoints.map((point) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 6.0),
                                      child: Icon(Icons.check_circle,
                                          size: 14,
                                          color: themeColor.withOpacity(0.7)),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        point,
                                        style: GoogleFonts.openSans(
                                          fontSize: 13,
                                          height: 1.5,
                                          color: Colors.black54,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList()
                          : [const SizedBox.shrink()],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    )
        .animate(delay: delay.ms)
        .fadeIn(duration: 600.ms)
        .slideY(begin: 0.1, curve: Curves.easeOut);
  }
}
