// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:unifaq/Core/theming/colors.dart';
import 'package:unifaq/Features/Onboarding/data/content_model.dart';
import 'package:unifaq/Features/SignUp/ui/widgets/signup.dart';

class Onboardingui extends StatefulWidget {
  const Onboardingui({super.key});

  @override
  State<Onboardingui> createState() => _OnboardinguiState();
}

class _OnboardinguiState extends State<Onboardingui>
    with TickerProviderStateMixin {
  int currentIndex = 0;
  late PageController _pageController;
  late AnimationController _buttonController;
  late AnimationController _progressController;
  late Animation<double> _buttonAnimation;
  late Animation<double> _progressAnimation;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: currentIndex);

    // Initialize animation controllers
    _buttonController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _progressController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _buttonAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _buttonController, curve: Curves.easeInOut),
    );
    _progressAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _progressController, curve: Curves.easeOutCubic),
    );

    _progressController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _buttonController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      currentIndex = index;
    });
    _progressController.reset();
    _progressController.forward();

    // Haptic feedback
    HapticFeedback.lightImpact();
  }

  void _onButtonPressed() async {
    // Button press animation
    await _buttonController.forward();
    _buttonController.reverse();

    // Haptic feedback
    HapticFeedback.mediumImpact();

    if (currentIndex == contents.length - 1) {
      // ignore: use_build_context_synchronously
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionDuration: Duration(milliseconds: 800),
          pageBuilder: (_, __, ___) => const Signup(),
          transitionsBuilder: (_, animation, __, child) {
            return SlideTransition(
              position:
                  Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutCubic,
                    ),
                  ),
              child: FadeTransition(opacity: animation, child: child),
            );
          },
        ),
      );
    } else {
      _pageController.nextPage(
        duration: Duration(milliseconds: 400),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background.white,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              background.white,
              SecondaryColors.surfaceblue,
              background.white,
            ],
            stops: const [0.0, 0.5, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top Progress Bar
              _buildProgressBar(),

              // Skip Button (Top Right)
              if (currentIndex != contents.length - 1) _buildTopSkipButton(),

              // PageView Content
              Expanded(
                flex: 7,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: contents.length,
                  onPageChanged: _onPageChanged,
                  itemBuilder: (context, i) => _buildPage(i),
                  physics: const BouncingScrollPhysics(),
                ),
              ),

              // Bottom Navigation Section
              Expanded(flex: 2, child: _buildBottomNavigation()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressBar() {
    return Container(
      height: 4.h,
      margin: EdgeInsets.symmetric(horizontal: 32.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: greyColors.grey30,
        borderRadius: BorderRadius.circular(2.r),
      ),
      child: AnimatedBuilder(
        animation: _progressAnimation,
        builder: (context, child) {
          return LinearProgressIndicator(
            value: (currentIndex + _progressAnimation.value) / contents.length,
            backgroundColor: Colors.transparent,
            valueColor: AlwaysStoppedAnimation<Color>(PrimaryColors.mainblue),
            borderRadius: BorderRadius.circular(2.r),
          );
        },
      ),
    );
  }

  Widget _buildTopSkipButton() {
    return Align(
      alignment: Alignment.centerRight,
      child: Padding(
        padding: EdgeInsets.only(right: 32.w, bottom: 16.h),
        child: TextButton(
          onPressed: () {
            _pageController.animateToPage(
              contents.length - 1,
              duration: Duration(milliseconds: 600),
              curve: Curves.easeInOutCubic,
            );
          },
          style: TextButton.styleFrom(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.r),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Skip",
                style: TextStyle(
                  color: greyColors.grey70,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(width: 4.w),
              Icon(
                Icons.arrow_forward_ios,
                size: 14.sp,
                color: greyColors.grey70,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPage(int index) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 32.w),
      child: Column(
        children: [
          SizedBox(height: 40.h),

          // Enhanced Image Container
          AnimatedBuilder(
            animation: _progressAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: 0.8 + (_progressAnimation.value * 0.2),
                child: Container(
                  height: 280.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(32.r),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [background.white, SecondaryColors.surfaceblue],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: PrimaryColors.mainblue.withOpacity(0.1),
                        blurRadius: 30.r,
                        offset: Offset(0, 15.h),
                        spreadRadius: -5.r,
                      ),
                      BoxShadow(
                        color: PrimaryColors.mainblue.withOpacity(0.15),
                        blurRadius: 40.r,
                        offset: Offset(0, 20.h),
                        spreadRadius: -10.r,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(32.r),
                    child: Stack(
                      children: [
                        // Background pattern
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: RadialGradient(
                                center: Alignment.topRight,
                                radius: 1.5,
                                colors: [
                                  PrimaryColors.mainblue.withOpacity(0.05),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        ),
                        // Main image
                        Center(
                          child: Image.asset(
                            contents[index].image,
                            fit: BoxFit.contain,
                            height: 200.h,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),

          SizedBox(height: 48.h),

          // Enhanced Title
          AnimatedSwitcher(
            duration: Duration(milliseconds: 600),
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position:
                      Tween<Offset>(
                        begin: Offset(0, 0.3),
                        end: Offset.zero,
                      ).animate(
                        CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeOutBack,
                        ),
                      ),
                  child: child,
                ),
              );
            },
            child: Text(
              contents[index].title,
              key: ValueKey(contents[index].title),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 32.sp,
                fontWeight: FontWeight.w900,
                color: PrimaryColors.darkblue,
                height: 1.2,
                letterSpacing: -0.5,
              ),
            ),
          ),

          SizedBox(height: 20.h),

          // Enhanced Description
          AnimatedSwitcher(
            duration: Duration(milliseconds: 600),
            transitionBuilder: (child, animation) {
              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position:
                      Tween<Offset>(
                        begin: Offset(0, 0.3),
                        end: Offset.zero,
                      ).animate(
                        CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeOutCubic,
                        ),
                      ),
                  child: child,
                ),
              );
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Text(
                contents[index].description,
                key: ValueKey(contents[index].description),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17.sp,
                  color: background.body,
                  height: 1.6,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Column(
      children: [
        // Enhanced Dots Indicator
        SizedBox(
          height: 60.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              contents.length,
              (index) => _buildEnhancedDot(index),
            ),
          ),
        ),

        // Enhanced Action Button
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.w),
          child: AnimatedBuilder(
            animation: _buttonAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _buttonAnimation.value,
                child: GestureDetector(
                  onTapDown: (_) => _buttonController.forward(),
                  onTapUp: (_) => _onButtonPressed(),
                  onTapCancel: () => _buttonController.reverse(),
                  child: Container(
                    height: 64.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          PrimaryColors.mainblue,
                          PrimaryColors.mainblue80,
                          PrimaryColors.mainblue60,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20.r),
                      boxShadow: [
                        BoxShadow(
                          color: PrimaryColors.mainblue.withOpacity(0.4),
                          blurRadius: 20.r,
                          offset: Offset(0, 10.h),
                          spreadRadius: -2.r,
                        ),
                        BoxShadow(
                          color: Colors.white.withOpacity(0.2),
                          blurRadius: 1.r,
                          offset: Offset(0, -1.h),
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        // Shimmer effect
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20.r),
                              gradient: LinearGradient(
                                colors: [
                                  Colors.white.withOpacity(0.0),
                                  Colors.white.withOpacity(0.1),
                                  Colors.white.withOpacity(0.0),
                                ],
                                stops: [0.0, 0.5, 1.0],
                                begin: Alignment(-1.0, -1.0),
                                end: Alignment(1.0, 1.0),
                              ),
                            ),
                          ),
                        ),
                        // Button content
                        Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                currentIndex == contents.length - 1
                                    ? "Get Started"
                                    : "Continue",
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Icon(
                                currentIndex == contents.length - 1
                                    ? Icons.rocket_launch_rounded
                                    : Icons.arrow_forward_rounded,
                                color: Colors.white,
                                size: 20.sp,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        SizedBox(height: 24.h),
      ],
    );
  }

  Widget _buildEnhancedDot(int index) {
    final isActive = currentIndex == index;

    return AnimatedContainer(
      duration: Duration(milliseconds: 400),
      curve: Curves.easeInOutCubic,
      height: 12.h,
      width: isActive ? 32.w : 12.w,
      margin: EdgeInsets.symmetric(horizontal: 6.w),
      decoration: BoxDecoration(
        gradient: isActive
            ? LinearGradient(
                colors: [PrimaryColors.mainblue, PrimaryColors.mainblue80],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              )
            : null,
        color: isActive ? null : greyColors.grey40,
        borderRadius: BorderRadius.circular(6.r),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: PrimaryColors.mainblue.withOpacity(0.4),
                  blurRadius: 8.r,
                  offset: Offset(0, 2.h),
                ),
              ]
            : null,
      ),
    );
  }
}
