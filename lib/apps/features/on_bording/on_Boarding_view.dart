import 'package:doctor/apps/core/widgets/background_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  final List<Map<String, String>> pages = [
    {
      'image': 'assets/images/onboarding1.png',
      'title': 'Find Trusted Doctors',
      'description':
          'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.',
    },
    {
      'image': 'assets/images/onboarding2.png',
      'title': 'Choose Best Doctors',
      'description':
          'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.',
    },
    {
      'image': 'assets/images/onboarding3.png.jpg',
      'title': 'Easy Appointments',
      'description':
          'Contrary to popular belief, Lorem Ipsum is not simply random text. It has roots in a piece of it over 2000 years old.',
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void nextPage() {
    if (currentPage < pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      context.go('/choose_role');
    }
  }

  void skip() {
    context.go('/choose_role');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AppBackground(
        child: PageView.builder(
          controller: _pageController,
          itemCount: pages.length,
          onPageChanged: (index) {
            setState(() {
              currentPage = index;
            });
          },
          itemBuilder: (context, index) {
            return _buildPage(pages[index], index);
          },
        ),
      ),
    );
  }

  Widget _buildPage(Map<String, String> page, int index) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        // Position the background green circle dynamically based on the page index to match UI
        Widget backgroundCircle;
        if (index == 0) {
          // Page 1: Shifted slightly to the top-right
          backgroundCircle = Positioned(
            top: -70,
            right: -60,
            child: Container(
              width: 290,
              height: 290,
              decoration: const BoxDecoration(
                color: Color(0xFF0EBE7F),
                shape: BoxShape.circle,
              ),
            ),
          );
        } else if (index == 1) {
          // Page 2: Centered at the top
          backgroundCircle = Positioned(
            top: -90,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 290,
                height: 290,
                decoration: const BoxDecoration(
                  color: Color(0xFF0EBE7F),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          );
        } else {
          // Page 3: Shifted slightly to the top-left
          backgroundCircle = Positioned(
            top: -70,
            left: -60,
            child: Container(
              width: 290,
              height: 290,
              decoration: const BoxDecoration(
                color: Color(0xFF0EBE7F),
                shape: BoxShape.circle,
              ),
            ),
          );
        }

        return Stack(
          children: [
            backgroundCircle,
            Positioned(
              top: 55,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: width * 0.74,
                  height: width * 0.74,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 6),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      page['image']!,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 32,
              right: 32,
              top: height * 0.58,
              child: Column(
                children: [
                  Text(
                    page['title']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    page['description']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Color(0xFF677294),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 32,
              right: 32,
              bottom: 80,
              child: SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0EBE7F),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Text(
                    index == pages.length - 1 ? 'Get Started' : 'Next',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 36,
              left: 0,
              right: 0,
              child: GestureDetector(
                onTap: skip,
                child: const Center(
                  child: Text(
                    'Skip',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF677294),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}