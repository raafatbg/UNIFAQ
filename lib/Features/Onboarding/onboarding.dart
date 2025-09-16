// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:unifaq/Features/Onboarding/widgets/onboardingui.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  @override
  Widget build(BuildContext context) {
    return Onboardingui();
  }
}
