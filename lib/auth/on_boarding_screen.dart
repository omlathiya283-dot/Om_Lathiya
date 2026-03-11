import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'login_screen.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {

  int selectedIndex = 0;

  late PageController _pageController;

  final List<Map<String, String>> _onboardData = [
    {
      "image": 'assets/images/1-OB.png',
      "title": "Shop Smart, Live Better",
      "subtitle":
      "Discover trending products and unbeatable deals right from your phone.",
    },
    {
      "image": 'assets/images/2-OB.png',
      "title": "Easy & Fast Shopping",
      "subtitle":
      "Add your favorite items to the cart and enjoy seamless checkout in seconds.",
    },
    {
      "image": "assets/images/3-OB.png",
      "title": "Pay Your Way — Securely",
      "subtitle":
      "Choose from UPI, cards, or cash on delivery — shopping made safe and flexible.",
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }
 
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 50,right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,

              children: [
                InkWell(
                  onTap: (){
                    Get.offAll(LoginScreen());
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text("Skip>>", style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black45, fontSize: 13),),
                  ),
                )
              ],
            ),
          ),

          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _onboardData.length,
              onPageChanged: (index) {
                setState(() {
                  selectedIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Image.asset(
                        _onboardData[index]['image']!,
                        height: 350,
                      ),

                      const SizedBox(height: 30),

                      Text(
                        _onboardData[index]['title']!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        _onboardData[index]['image']!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          SizedBox(
            height: 30,
            child: ListView.builder(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: _onboardData.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(5),
                  child: Icon(
                    Icons.circle,
                    size: 10,
                    color: selectedIndex == index
                        ? Colors.blue
                        : Colors.grey,
                  ),
                );
              },
            ),
          ),

          InkWell(
            onTap: _nextPage,
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.symmetric(vertical: 14),
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF2563EB),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Text(
                selectedIndex == _onboardData.length - 1
                      ? "Get Started"
                      : "Next",
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _nextPage() {

    if (selectedIndex < _onboardData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeInOut,
      );
    }
    else {
      Get.offAll(const LoginScreen());
      print("Onboarding Completed");
    }
  }
}
