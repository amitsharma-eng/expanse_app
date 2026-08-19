import 'package:flutter/material.dart';
import 'home_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int _currentPage = 0;
  final PageController _pageController = PageController();

  final List<Map<String, String>> _onboardingData = [
    {
      'title': 'Easy way to monitor\nyour expense',
      'subtitle': 'Safe your future by managing your\nexpense right now',
      'image': 'https://img.freepik.com/free-vector/financial-data-concept-illustration_114360-3162.jpg',
    },
    {
      'title': 'Save your money\nconveniently',
      'subtitle': 'Invest in your future by saving money\nfrom small expenses',
      'image': 'https://img.freepik.com/free-vector/saving-money-concept-illustration_114360-3502.jpg',
    },
    {
      'title': 'Detailed analysis\nof your spending',
      'subtitle': 'Get reports of your monthly spending\nand track your habits',
      'image': 'https://img.freepik.com/free-vector/revenue-concept-illustration_114360-2802.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF1B4C8), // Pink top
              Color(0xFF9EA3EB), // Purple bottom
            ],
            stops: [0.4, 0.6],
          ),
        ),
        child: Stack(
          children: [
            // Background decorative circles
            Positioned(
              top: -100,
              right: -100,
              child: Container(
                width: 300,
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              bottom: -50,
              left: -50,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: const Color(0xFF9397EF).withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            SafeArea(
              child: Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(40),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Logo
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.account_balance_wallet_rounded,
                            color: Color(0xFF9EA3EB),
                            size: 32,
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Monety',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1E1E2D),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // PageView for Illustration and Text
                      SizedBox(
                        height: 400,
                        child: PageView.builder(
                          controller: _pageController,
                          onPageChanged: (index) {
                            setState(() {
                              _currentPage = index;
                            });
                          },
                          itemCount: _onboardingData.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(24),
                                  child: Image.network(
                                    _onboardingData[index]['image']!,
                                    height: 220,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        height: 220,
                                        width: double.infinity,
                                        color: const Color(0xFFF1F5F9),
                                        child: Icon(Icons.image, size: 50, color: Colors.indigo.shade200),
                                      );
                                    },
                                  ),
                                ),
                                const SizedBox(height: 30),
                                Text(
                                  _onboardingData[index]['title']!,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1E1E2D),
                                    height: 1.2,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  _onboardingData[index]['subtitle']!,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey,
                                    height: 1.5,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      
                      const SizedBox(height: 20),

                      // Bottom Row: Indicators and Button
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Page Indicators
                          Row(
                            children: List.generate(
                              _onboardingData.length,
                              (index) => Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: _buildIndicator(index == _currentPage),
                              ),
                            ),
                          ),

                          // Next Button
                          InkWell(
                            onTap: () {
                              if (_currentPage < _onboardingData.length - 1) {
                                _pageController.nextPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeIn,
                                );
                              } else {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                                );
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: const Color(0xFFD98FB1),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Icon(
                                _currentPage == _onboardingData.length - 1
                                    ? Icons.check
                                    : Icons.arrow_forward,
                                color: Colors.white,
                                size: 24,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIndicator(bool isActive) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFE4C38B) : const Color(0xFFF1F5F9),
        shape: BoxShape.circle,
      ),
    );
  }
}
