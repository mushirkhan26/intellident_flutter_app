import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../auth/view/login_screen.dart';
import 'onboarding_viewmodal.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OnboardingViewModel(),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Consumer<OnboardingViewModel>(
          builder: (context, vm, _) {
            return Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: vm.pageController,
                    itemCount: vm.pages.length,
                    onPageChanged: vm.onPageChanged,
                    itemBuilder: (context, index) {
                      final page = vm.pages[index];
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(page.icon, style: const TextStyle(fontSize: 80)),
                          const SizedBox(height: 20),
                          Text(
                            page.title,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 30),
                            child: Text(
                              page.description,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (_) => const LoginScreen()),
                            );
                          },
                        child: const Text('Skip',style: TextStyle(color: Colors.black),),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
                        onPressed: vm.isLastPage ? () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (_) => const LoginScreen()),
                          );
                        } : vm.nextPage,
                        child: Text(vm.isLastPage ? 'Get Started' : 'Next',style: TextStyle(color: Colors.black),),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
