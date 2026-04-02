import 'package:flutter/material.dart';
import 'package:vora/theme/tripify_colors.dart';
import 'package:vora/screens/setup/login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingData> _pages = [
    OnboardingData(
      title: 'Discover Your Next Adventure',
      description: 'Tripify curates travel gems just for you. Get personalized destination recommendations and start building your dream journey.',
      mockupType: MockupType.discover,
    ),
    OnboardingData(
      title: 'Save and Plan Your Adventures',
      description: 'Found your dream destination? Add it to your saved list for later. Tripify keeps your travel dreams organized and within reach.',
      mockupType: MockupType.save,
    ),
    OnboardingData(
      title: 'Intelligent Trip Planning with Tripify AI',
      description: 'Let our AI plan a detailed trip tailored to your preferences. Easy planning for your unforgettable experience.',
      mockupType: MockupType.ai,
    ),
  ];

  void _onNext() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _onSkip();
    }
  }

  void _onSkip() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TripifyColors.primary,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Mockup Image Display (Top 55%)
            Expanded(
              flex: 55,
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  return _MockupDisplay(type: _pages[index].mockupType);
                },
              ),
            ),
            // Content Area (Bottom 45%)
            Expanded(
              flex: 45,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24.0),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 24),
                    // Title
                    Text(
                      _pages[_currentPage].title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: TripifyColors.textMain,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Description
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        _pages[_currentPage].description,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          color: TripifyColors.textLight,
                          height: 1.5,
                        ),
                      ),
                    ),
                    const Spacer(),
                    // Page Indicator
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_pages.length, (index) {
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: _currentPage == index ? 24 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: _currentPage == index ? TripifyColors.primary : Colors.grey[300],
                            borderRadius: BorderRadius.circular(4),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 40),
                    // Buttons
                    Row(
                      children: [
                        if (_currentPage < _pages.length - 1) ...[
                          Expanded(
                            child: TextButton(
                              onPressed: _onSkip,
                              style: TextButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                backgroundColor: TripifyColors.buttonSkipBackground,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                              ),
                              child: const Text('Skip', style: TextStyle(color: TripifyColors.primary, fontWeight: FontWeight.bold)),
                            ),
                          ),
                          const SizedBox(width: 16),
                        ],
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _onNext,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: TripifyColors.primary,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                            ),
                            child: Text(
                              _currentPage < _pages.length - 1 ? 'Continue' : 'Get Started',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum MockupType { discover, save, ai }

class OnboardingData {
  final String title;
  final String description;
  final MockupType mockupType;

  OnboardingData({required this.title, required this.description, required this.mockupType});
}

class _MockupDisplay extends StatelessWidget {
  final MockupType type;

  const _MockupDisplay({required this.type});

  @override
  Widget build(BuildContext context) {
    // This widget simulates the "App Screenshot/Mockup" visuals seen in the designs.
    return Container(
      margin: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: Column(
          children: [
            // Dynamic Header based on Mockup Type
            Container(
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.menu, color: TripifyColors.primary),
                  Text(
                    type == MockupType.discover ? 'Tripify' : type == MockupType.save ? 'Saved' : 'Trip Planning',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const Icon(Icons.search, color: Colors.grey),
                ],
              ),
            ),
            // Dynamic Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (type == MockupType.discover) ...[
                      const Text('Popular Destinations', style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      Expanded(
                        child: Row(
                          children: [
                            _MockupCard(label: 'Tokyo, Japan', color: Colors.pink[100]!),
                            const SizedBox(width: 12),
                            _MockupCard(label: 'Paris, France', color: Colors.blue[100]!),
                          ],
                        ),
                      ),
                    ] else if (type == MockupType.save) ...[
                      Expanded(
                        child: _MockupCard(label: 'Tokyo, Japan', color: Colors.pink[100]!, isWide: true),
                      ),
                      const SizedBox(height: 12),
                      Expanded(
                        child: _MockupCard(label: 'Prague, Czechia', color: Colors.orange[100]!, isWide: true),
                      ),
                    ] else ...[
                      const Row(
                        children: [
                          Icon(Icons.arrow_back),
                          Spacer(),
                          Icon(Icons.share),
                          SizedBox(width: 16),
                          Icon(Icons.more_vert),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Container(
                        height: 120,
                        width: double.infinity,
                        decoration: BoxDecoration(color: Colors.pink[100]!, borderRadius: BorderRadius.circular(16)),
                      ),
                      const SizedBox(height: 16),
                      const Text('Tokyo, Japan', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const Text('Dec 12 - Dec 14, 2023 • 2 Persons', style: TextStyle(color: Colors.grey, fontSize: 12)),
                      const Spacer(),
                      Container(height: 8, width: 200, color: Colors.grey[200]),
                      const SizedBox(height: 8),
                      Container(height: 8, width: 140, color: Colors.grey[200]),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MockupCard extends StatelessWidget {
  final String label;
  final Color color;
  final bool isWide;

  const _MockupCard({required this.label, required this.color, this.isWide = false});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: isWide ? 0 : 1,
      child: Container(
        width: isWide ? double.infinity : null,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: color.withOpacity(0.3), borderRadius: BorderRadius.circular(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: Container(decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)))),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
