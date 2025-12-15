import 'package:flutter/material.dart';
import 'package:ordering_app/theme/colors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  final PageController controller = PageController(initialPage: 0);

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: onboardList.length,
                itemBuilder: (context, index) {
                  final isLast = index == onboardList.length - 1;

                  return OnboardContent(
                    image: onboardList[index].image,
                    title: onboardList[index].title,
                    description: onboardList[index].description,
                    isLast: isLast,
                    onNext: () {
                      if (isLast) {
                        // Navigate or close
                        Navigator.pushNamed(context, '/signup');
                      } else {
                        controller.nextPage(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.ease,
                        );
                      }
                    },
                    controller: controller,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Onboard {
  final String image, title, description;

  Onboard({
    required this.image,
    required this.title,
    required this.description,
  });
}

final List<Onboard> onboardList = [
  Onboard(
    image: 'assets/images/delivery.png',
    title: 'The best\n Delivery Service',
    description: 'Fast delivery of any types of goods\n at any time of the day',
  ),
  Onboard(
    image: 'assets/images/packages.png',
    title: 'Wide range of\ngoods for delivery',
    description: 'You only need a few steps to\ncreate an order',
  ),
  Onboard(
    image: 'assets/images/order.png',
    title: 'Quick and Easy\nOrder Creation',
    description: 'You only need a few steps to\ncreate an order',
  ),
];

class OnboardContent extends StatelessWidget {
  const OnboardContent({
    super.key,
    required this.image,
    required this.title,
    required this.description,
    required this.isLast,
    required this.onNext,
    required this.controller,
  });

  final String image, title, description;
  final bool isLast;
  final VoidCallback onNext;
  final PageController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(padding: const EdgeInsets.all(20), child: Image.asset(image)),

        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
            width: double.infinity,
            decoration: const BoxDecoration(color: Colors.white),
            child: Column(
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    height: 1.1,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16),
                ),

                const Spacer(),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SmoothPageIndicator(
                      controller: controller,
                      count: onboardList.length,
                      effect: ExpandingDotsEffect(
                        dotColor: Colors.grey.shade400,
                        activeDotColor: AppColors.primaryColor,
                        dotWidth: 7,
                        dotHeight: 7,
                      ),
                    ),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                      ),
                      onPressed: onNext,
                      child: Text(
                        isLast ? "Start" : "Next",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
