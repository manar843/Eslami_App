import 'package:flutter/material.dart';
import 'home/home_screen.dart';
import 'home/tabs/quran/quran_tab.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  static const String routeName = 'onboarding';

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff202020),
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // pages
          PageView(
            controller: _controller,
            onPageChanged: (index) {
              setState(() {
                currentPage = index;
              });
            },
            children: [
              // page one
              Center(
                child: Column(
                  children: [
                    Image(image: AssetImage('assets/images/islamiLogo.png')),
                    SizedBox(height: 50),
                    Image(image: AssetImage('assets/images/sentence.png')),
                    SizedBox(height: 50),
                    const Text(
                      "Welcome To Islmi App",
                      style: TextStyle(
                        color: Color(0xffE2BE7F),
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // page 2
              Center(
                child: Column(
                  children: [
                    Image(image: AssetImage('assets/images/islamiLogo.png')),
                    SizedBox(height: 16),
                    Image(image: AssetImage('assets/images/mosque.png')),
                    SizedBox(height: 16),
                    Text(
                      "Welcome To Islmi App",
                      style: TextStyle(
                        color: Color(0xffE2BE7F),
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "We Are Very Excited To Have You In Our \n Community",
                      style: TextStyle(
                        color: Color(0xffE2BE7F),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // page 3
              Center(
                child: Column(
                  children: [
                    Image(image: AssetImage('assets/images/islamiLogo.png')),
                    SizedBox(height: 20),
                    Image(image: AssetImage('assets/images/moshaf.png')),
                    SizedBox(height: 20),
                    Text(
                      "Reading the Quran",
                      style: TextStyle(
                        color: Color(0xffE2BE7F),
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 13),
                    Text(
                      "Read, and your Lord is the Most Generous",
                      style: TextStyle(
                        color: Color(0xffE2BE7F),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // page 4
              Center(
                child: Column(
                  children: [
                    Image(image: AssetImage('assets/images/islamiLogo.png')),
                    SizedBox(height: 18),
                    Image(image: AssetImage('assets/images/doaa.png')),
                    SizedBox(height: 18),
                    Text(
                      "Bearish",
                      style: TextStyle(
                        color: Color(0xffE2BE7F),
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "Praise the name of your Lord, the Most \n High",
                      style: TextStyle(
                        color: Color(0xffE2BE7F),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // page 5
              Center(
                child: Column(
                  children: [
                    Image(image: AssetImage('assets/images/islamiLogo.png')),
                    SizedBox(height: 18),
                    Image(image: AssetImage('assets/images/radio.png')),
                    SizedBox(height: 18),
                    Text(
                      "Holy Quran Radio",
                      style: TextStyle(
                        color: Color(0xffE2BE7F),
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "You can listen to the Holy Quran Radio \n through the application for free and easily",
                      style: TextStyle(
                        color: Color(0xffE2BE7F),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          Positioned(
            bottom: 5,
            left: 10,
            right: 10,
            child: Row(
              children: [
                if (currentPage > 0)
                  TextButton(
                    onPressed: () {
                      _controller.previousPage(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: Text(
                      "Back",
                      style: const TextStyle(
                        color: Color(0xffE2BE7F),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                else
                  const SizedBox(width: 70),
                 //points
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: currentPage == index ? 12 : 8,
                      height: currentPage == index ? 12 : 8,
                        decoration: BoxDecoration(
                          color: currentPage == index
                              ? Color(0xffE2BE7F)
                              : Colors.grey,
                          shape: BoxShape.circle,
                        ),
                      );
                    }),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    if (currentPage == 4) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => HomeScreen()),
                      );
                    }
                    else {
                      _controller.nextPage(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                  child: Text(
                    currentPage == 4 ? "Start" : "Next",
                    style: const TextStyle(
                      color: Color(0xffE2BE7F),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
