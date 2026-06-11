import 'package:flutter/material.dart';
import '../../../../core/theme/colours.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageDisplay(
        pages: [
          Page(
            title: 'MEDICAL LIBRARY IN YOUR POCKET',
            description:
                'Online resources and expert advice compiled all in one platform.',
            imagePath: 'assets/book.png',
            bgColor: AppColours.primary,
          ),
          Page(
            title: 'TAP WHERE IT HURTS',
            description:
                'Tell us your symptoms and get a diagnosis on the spot.',
            imagePath: 'assets/search.png',
            bgColor: AppColours.secondary,
          ),
          Page(
            title: 'FIND HELP WHERE AND WHEN YOU NEED IT',
            description:
                'Locate the nearest clinics, hospitals, and pharmacies with our built-in map.',
            imagePath: 'assets/map.png',
            bgColor: AppColours.tertiary,
          ),
          Page(
            title: 'Health in your hands. Health point blank.',
            description: '',
            imagePath: 'assets/smartphone.png',
            bgColor: AppColours.quaternary,
          ),
        ],
      ),
    );
  }
}

class PageDisplay extends StatefulWidget {
  final List<Page> pages;

  const PageDisplay({super.key, required this.pages});

  @override
  State<PageDisplay> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<PageDisplay> {
  // Store the currently visible page
  int _currentPage = 0;
  // Define a controller for the pageview
  final PageController _pageController = PageController(initialPage: 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        color: widget.pages[_currentPage].bgColor,
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                // Pageview to render each page
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: widget.pages.length,
                  onPageChanged: (idx) {
                    // Change current page when pageview changes
                    setState(() {
                      _currentPage = idx;
                    });
                  },
                  itemBuilder: (context, idx) {
                    final page = widget.pages[idx];
                    return Column(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Padding(
                            padding: const EdgeInsets.all(32.0),
                            child: Image.asset(page.imagePath),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Text(
                                  page.title,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                        color: page.textColor,
                                      ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                              Container(
                                constraints: const BoxConstraints(
                                  maxWidth: 360,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24.0,
                                  vertical: 8.0,
                                ),
                                child: Text(
                                  page.description,

                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        fontSize: 16,
                                        color: page.textColor,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // Current page indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: widget.pages
                    .map(
                      (item) => AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        width: _currentPage == widget.pages.indexOf(item)
                            ? 30
                            : 8,
                        height: 8,
                        margin: const EdgeInsets.all(2.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10.0),
                        ),
                      ),
                    )
                    .toList(),
              ),

              // Bottom buttons
              SizedBox(
                height: 100,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // skip button
                    if (_currentPage != widget.pages.length - 1)
                      TextButton(
                        style: TextButton.styleFrom(
                          visualDensity: VisualDensity.comfortable,
                          foregroundColor: Colors.white,
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        onPressed: () {
                          _pageController.animateToPage(
                            widget.pages.length - 1,
                            curve: Curves.easeInOutCubic,
                            duration: const Duration(milliseconds: 250),
                          );
                        },
                        child: Row(
                          children: [
                            const Text("SKIP"),
                            const SizedBox(width: 8),
                            Icon(Icons.skip_next),
                          ],
                        ),
                      ),

                    const Spacer(),

                    // next button
                    TextButton(
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.comfortable,
                        foregroundColor: Colors.white,
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      onPressed: () {
                        if (_currentPage == widget.pages.length - 1) {
                          Navigator.pushReplacementNamed(context, '/login');
                        } else {
                          _pageController.animateToPage(
                            _currentPage + 1,
                            curve: Curves.easeInOutCubic,
                            duration: const Duration(milliseconds: 250),
                          );
                        }
                      },
                      child: Row(
                        children: [
                          Text(
                            _currentPage == widget.pages.length - 1
                                ? "GET STARTED"
                                : "NEXT",
                          ),
                          const SizedBox(width: 8),
                          Icon(
                            _currentPage == widget.pages.length - 1
                                ? Icons.done
                                : Icons.arrow_forward,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Page {
  final String title;
  final String description;
  final String imagePath;
  final Color bgColor;
  final Color textColor;

  Page({
    required this.title,
    required this.description,
    required this.imagePath,
    this.bgColor = Colors.blue,
    this.textColor = Colors.white,
  });
}
