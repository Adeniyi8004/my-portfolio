// Add below your imports (or into a new file and import it)
import 'dart:async';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Simple model
class Quote {
  final String text;
  final String author;
  Quote(this.text, this.author);
}

// Replace / extend this list with whatever quotes you want
final List<Quote> defaultQuotes = [
  Quote('First, solve the problem. Then, write the code.', 'John Johnson'),
  Quote(
      'Programs must be written for people to read, and only incidentally for machines to execute.',
      'Harold Abelson'),
  Quote('Good code is its own best documentation.', 'Steve McConnell'),
  Quote('The best way to predict the future is to invent it.', 'Alan Kay'),
  Quote('Make it work. Make it right. Make it fast.', 'Kent Beck'),
];

class QuoteCarousel extends StatefulWidget {
  final double width;
  final double height;
  final List<Quote> quotes;
  final Duration autoPlayDuration;

  const QuoteCarousel({
    Key? key,
    required this.width,
    required this.height,
    this.quotes = const [],
    this.autoPlayDuration = const Duration(seconds: 5),
  }) : super(key: key);

  @override
  _QuoteCarouselState createState() => _QuoteCarouselState();
}

class _QuoteCarouselState extends State<QuoteCarousel> {
  late final PageController _pageController;
  Timer? _timer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    if ((widget.quotes.length) > 1) {
      _timer = Timer.periodic(widget.autoPlayDuration, (_) {
        final next = (_currentPage + 1) % widget.quotes.length;
        if (mounted) {
          _pageController.animateToPage(
            next,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        }
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final quotes = widget.quotes.isEmpty ? defaultQuotes : widget.quotes;

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: quotes.length,
              onPageChanged: (index) => setState(() => _currentPage = index),
              itemBuilder: (context, index) {
                final q = quotes[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12.0, vertical: 8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AutoSizeText(
                        '“${q.text}”',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                        ),
                        maxFontSize: 25,
                        minFontSize: 10,
                        maxLines: 3,
                        textAlign: TextAlign.left,
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: AutoSizeText(
                          '- ${q.author}',
                          style: GoogleFonts.inter(
                            color: Colors.white.withOpacity(0.6),
                            fontWeight: FontWeight.w400,
                          ),
                          maxFontSize: 12,
                          minFontSize: 6,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // indicators
          if (quotes.length > 1)
            Padding(
              padding: const EdgeInsets.only(top: 6.0, bottom: 4.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(quotes.length, (i) {
                  final isActive = i == _currentPage;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: isActive ? 14 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: isActive
                          ? Colors.white
                          : Colors.white70.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  );
                }),
              ),
            ),
        ],
      ),
    );
  }
}
