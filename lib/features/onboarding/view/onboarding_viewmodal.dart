import 'package:flutter/material.dart';
import '../model/onboarding_model.dart';

class OnboardingViewModel extends ChangeNotifier {
  final PageController pageController = PageController();
  int currentIndex = 0;

  final List<OnboardingModel> pages = [
    OnboardingModel(
      title: 'Welcome to IntelliDent',
      description: 'Your smart dental care companion',
      icon: '🦷',
    ),
    OnboardingModel(
      title: 'Track Dental Health',
      description: 'Get tips and reminders for better care',
      icon: '📊',
    ),
    OnboardingModel(
      title: 'Stay Healthy',
      description: 'Simple habits for a brighter smile',
      icon: '😁',
    ),
  ];

  void onPageChanged(int index) {
    currentIndex = index;
    notifyListeners();
  }

  void nextPage() {
    if (currentIndex < pages.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  bool get isLastPage => currentIndex == pages.length - 1;
}
