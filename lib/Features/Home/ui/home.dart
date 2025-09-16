// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:math' as math;

import 'package:unifaq/Core/theming/colors.dart';
import 'package:unifaq/Core/theming/style.dart';
import 'package:unifaq/Features/Chat%20bot/ui/chatbot.dart';

void main() {
  runApp(const UniversityFAQApp());
}

class UniversityFAQApp extends StatelessWidget {
  const UniversityFAQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'UniBot - Course FAQ Assistant',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            primaryColor: PrimaryColors.mainblue,
            colorScheme: ColorScheme.fromSeed(
              seedColor: PrimaryColors.mainblue,
              brightness: Brightness.dark,
            ),
            fontFamily: 'SF Pro Display',
          ),
          home: const HomePage(),
        );
      },
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  // Controllers
  late final AnimationController _floatingController;
  late final AnimationController _fadeController;
  late final AnimationController _slideController;
  late final AnimationController _rotationController;
  late final AnimationController _pulseController;
  late final AnimationController _waveController;
  late final AnimationController _particleController;
  late final AnimationController _gradientShiftController;

  // Animations
  late final Animation<double> _floatingAnimation;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _rotationAnimation;
  late final Animation<double> _pulseAnimation;
  late final Animation<double> _waveAnimation;
  late final Animation<double> _particleAnimation;
  late final Animation<double> _gradientShiftAnimation;

  bool _animationsEnabled = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeAnimations();
    _startEntryAnimations();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateAnimationsEnabled();
  }

  void _startEntryAnimations() {
    if (_animationsEnabled) {
      _fadeController.forward();
      _slideController.forward();
    }
  }

  void _updateAnimationsEnabled() {
    final reduceMotion = MediaQuery.maybeOf(context)?.accessibleNavigation ?? false;
    _animationsEnabled = !reduceMotion;

    final repeating = <AnimationController>[
      _floatingController,
      _rotationController,
      _pulseController,
      _waveController,
      _particleController,
      _gradientShiftController,
    ];

    if (_animationsEnabled) {
      for (final c in repeating) {
        if (!c.isAnimating) {
          // controllers التي تحتاج reverse
          if (c == _floatingController ||
              c == _pulseController ||
              c == _gradientShiftController) {
            c.repeat(reverse: true);
          } else {
            c.repeat();
          }
        }
      }
    } else {
      for (final c in repeating) {
        c.stop();
      }
    }
  }

  void _initializeAnimations() {
    _floatingController =
        AnimationController(duration: const Duration(seconds: 4), vsync: this)
          ..repeat(reverse: true);
    _fadeController =
        AnimationController(duration: const Duration(milliseconds: 1500), vsync: this);
    _slideController =
        AnimationController(duration: const Duration(milliseconds: 1200), vsync: this);
    _rotationController =
        AnimationController(duration: const Duration(seconds: 20), vsync: this)
          ..repeat();
    _pulseController =
        AnimationController(duration: const Duration(seconds: 2), vsync: this)
          ..repeat(reverse: true);
    _waveController =
        AnimationController(duration: const Duration(seconds: 3), vsync: this)
          ..repeat();
    _particleController =
        AnimationController(duration: const Duration(seconds: 2), vsync: this)
          ..repeat();
    _gradientShiftController =
        AnimationController(duration: const Duration(seconds: 10), vsync: this)
          ..repeat(reverse: true);

    _floatingAnimation = Tween<double>(begin: -15, end: 15).animate(
      CurvedAnimation(parent: _floatingController, curve: Curves.easeInOut),
    );

    _fadeAnimation =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeOut);

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.elasticOut),
    );

    _rotationAnimation = Tween<double>(begin: 0, end: 2 * math.pi)
        .animate(_rotationController);

    _pulseAnimation = Tween<double>(begin: 0.95, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _waveAnimation =
        Tween<double>(begin: 0, end: 1).animate(_waveController);

    _particleAnimation =
        Tween<double>(begin: 0, end: 1).animate(_particleController);

    _gradientShiftAnimation =
        Tween<double>(begin: 0, end: 1).animate(_gradientShiftController);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!mounted) return;
    if (state == AppLifecycleState.resumed) {
      _updateAnimationsEnabled();
      _startEntryAnimations();
    } else {
      // أوقف الأنيميشن بالخلفية لما التطبيق يوقف
      for (final c in [
        _floatingController,
        _rotationController,
        _pulseController,
        _waveController,
        _particleController,
        _gradientShiftController,
      ]) {
        c.stop();
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _floatingController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    _rotationController.dispose();
    _pulseController.dispose();
    _waveController.dispose();
    _particleController.dispose();
    _gradientShiftController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _buildAnimatedBackground(),
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: Column(
                  children: [
                    _buildModernHeader(),
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.only(bottom: 20.h),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Column(
                            children: [
                              SizedBox(height: 20.h),
                              RepaintBoundary(child: _buildHeroSection()),
                              SizedBox(height: 40.h),
                              _buildQuickActions(),
                              SizedBox(height: 35.h),
                              _buildTrendingTopics(),
                              SizedBox(height: 35.h),
                              _buildLiveStats(),
                              SizedBox(height: 35.h),
                              _buildRecentActivity(),
                              SizedBox(height: 30.h),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===== Background (Single AnimatedBuilder + RepaintBoundary) =====
  Widget _buildAnimatedBackground() {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: Listenable.merge(
          [_gradientShiftAnimation, _waveAnimation, _particleAnimation],
        ),
        builder: (context, _) {
          final gradientValue = _gradientShiftAnimation.value;
          final size = MediaQuery.of(context).size;

          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                stops: const [0.0, 0.3, 0.7, 1.0],
                colors: [
                  Color.lerp(const Color(0xFF1A1A2E), const Color(0xFF0F3460),
                      gradientValue)!,
                  Color.lerp(const Color(0xFF16213E), const Color(0xFF1A1A2E),
                      gradientValue)!,
                  Color.lerp(const Color(0xFF0F3460), PrimaryColors.darkblue,
                      gradientValue)!,
                  Color.lerp(PrimaryColors.darkblue, const Color(0xFF16213E),
                      gradientValue)!,
                ],
              ),
            ),
            child: Stack(
              children: [
                // particles
                for (int i = 0; i < 15; i++)
                  _buildParticle(i, size),

                // orbs
                for (int i = 0; i < 5; i++) _buildOrb(i),

                // overlay
                IgnorePointer(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          PrimaryColors.mainblue.withOpacity(0.08),
                          Colors.transparent,
                          PrimaryColors.mainbluesurface.withOpacity(0.04),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildParticle(int index, Size size) {
    final double v = (_particleAnimation.value + index * 0.3) % 1;
    final double y = (100 + index * 50 + math.sin(v * 2 * math.pi) * 30);
    return Positioned(
      left: v * size.width,
      top: y,
      child: Transform.rotate(
        angle: v * 2 * math.pi,
        child: Container(
          width: (2 + index % 3).toDouble(),
          height: (2 + index % 3).toDouble(),
          decoration: BoxDecoration(
            color: PrimaryColors.mainblue.withOpacity(0.6 - v * 0.3),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }

  Widget _buildOrb(int index) {
    final double off = index * 0.2;
    final double wave =
        math.sin((_waveAnimation.value * 2 * math.pi) + off);
    return Positioned(
      left: (50 + index * 80 + wave * 30).w,
      top: (100 + index * 150 + wave * 20).h,
      child: Container(
        width: (40 + index * 10).w,
        height: (40 + index * 10).h,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              PrimaryColors.mainblue.withOpacity(0.25),
              PrimaryColors.mainblue60.withOpacity(0.08),
              Colors.transparent,
            ],
          ),
        ),
      ),
    );
  }

  // ===== Header =====
  Widget _buildModernHeader() {
    return Container(
      margin: EdgeInsets.all(20.w),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
      decoration: BoxDecoration(
        color: background.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(25.r),
        border: Border.all(color: background.white.withOpacity(0.2), width: 1),
        boxShadow: [
          BoxShadow(
            color: PrimaryColors.mainblue.withOpacity(0.18),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [PrimaryColors.mainblue, PrimaryColors.mainblue80],
                  ),
                  borderRadius: BorderRadius.circular(15.r),
                ),
                child: Icon(Icons.psychology,
                    color: background.white, size: 20.sp),
              ),
              SizedBox(width: 12.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'UniBot AI',
                    style: TextStyle(
                      color: background.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Smart Assistant',
                    style:
                        TextStyle(color: greyColors.grey40, fontSize: 12.sp),
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              _buildGlassmorphicIcon(Icons.notifications_active,
                  hasNotification: true),
              SizedBox(width: 12.w),
              _buildGlassmorphicIcon(Icons.account_circle),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGlassmorphicIcon(IconData icon, {bool hasNotification = false}) {
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: background.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(15.r),
            border: Border.all(color: background.white.withOpacity(0.2)),
          ),
          child: Icon(icon, color: background.white, size: 20.sp),
        ),
        if (hasNotification)
          Positioned(
            right: 2.w,
            top: 2.h,
            child: Container(
              width: 8.w,
              height: 8.h,
              decoration: const BoxDecoration(
                color: SecondaryColors.fillred,
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }

  // ===== Hero Section =====
  Widget _buildHeroSection() {
    return Column(
      children: [
        // Animated bot avatar with particles
        Stack(
          alignment: Alignment.center,
          children: [
            // Pulsing ring
            AnimatedBuilder(
              animation: _pulseAnimation,
              builder: (context, _) {
                return Transform.scale(
                  scale: _pulseAnimation.value,
                  child: Container(
                    width: 200.w,
                    height: 200.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: PrimaryColors.mainblue.withOpacity(0.3),
                        width: 2,
                      ),
                    ),
                  ),
                );
              },
            ),
            // Rotating gradient ring
            AnimatedBuilder(
              animation: _rotationAnimation,
              builder: (context, _) {
                return Transform.rotate(
                  angle: _rotationAnimation.value,
                  child: Container(
                    width: 160.w,
                    height: 160.h,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: SweepGradient(
                        colors: [
                          Colors.transparent,
                          Color(0x80347AFF),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            // Main bot container (floating)
            AnimatedBuilder(
              animation: _floatingAnimation,
              builder: (context, _) {
                return Transform.translate(
                  offset: Offset(0, _floatingAnimation.value),
                  child: Container(
                    width: 130.w,
                    height: 130.h,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [background.white, Color(0xFFF8F9FD)],
                      ),
                      borderRadius: BorderRadius.circular(35.r),
                      boxShadow: [
                        BoxShadow(
                          color: PrimaryColors.mainblue.withOpacity(0.28),
                          blurRadius: 20.r,
                          offset: Offset(0, 10.h),
                        ),
                        BoxShadow(
                          color: background.white.withOpacity(0.4),
                          blurRadius: 8.r,
                          offset: Offset(0, -3.h),
                        ),
                      ],
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Icon(Icons.psychology,
                            size: 70.sp, color: PrimaryColors.mainblue),
                        Positioned(right: 20.w, top: 25.h, child: _buildAnimatedDot(0)),
                        Positioned(left: 25.w, bottom: 30.h, child: _buildAnimatedDot(1)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
        SizedBox(height: 40.h),

        // Title
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [background.white, greyColors.grey30],
          ).createShader(bounds),
          child: Text(
            'Meet Your\nAI Study Buddy 🚀',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 34.sp,
              fontWeight: FontWeight.w800,
              color: background.white,
              height: 1.2,
            ),
          ),
        ),
        SizedBox(height: 18.h),

        // Subtitle
        Container(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: PrimaryColors.mainblue20.withOpacity(0.3),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: PrimaryColors.mainblue40.withOpacity(0.5),
            ),
          ),
          child: Text(
            '🎓 Instant answers • 📚 Course guidance • ⚡ 24/7 support',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: background.white.withOpacity(0.9),
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        SizedBox(height: 35.h),

        _buildSuperChatButton(),
      ],
    );
  }

  Widget _buildAnimatedDot(int index) {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, _) {
        final delay = index * 0.5;
        final value = math.sin((_pulseAnimation.value * 2 * math.pi) + delay);
        return Transform.scale(
          scale: 1 + (value * 0.3),
          child: Container(
            width: 8.w,
            height: 8.h,
            decoration: BoxDecoration(
              color: PrimaryColors.mainblue,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: PrimaryColors.mainblue.withOpacity(0.5),
                  blurRadius: 5.r,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSuperChatButton() {
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, _) {
        return GestureDetector(
          onTap: () {
            HapticFeedback.heavyImpact();
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ChatBotPage()),
            );
          },
          child: Transform.scale(
            scale: _pulseAnimation.value * 0.98 + 0.02,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 16.h),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    PrimaryColors.mainblue,
                    PrimaryColors.mainblue80,
                    PrimaryColors.mainbluesurface,
                  ],
                ),
                borderRadius: BorderRadius.circular(30.r),
                boxShadow: [
                  BoxShadow(
                    color: PrimaryColors.mainblue.withOpacity(0.35),
                    blurRadius: 20.r,
                    offset: Offset(0, 10.h),
                  ),
                  BoxShadow(
                    color: background.white.withOpacity(0.08),
                    blurRadius: 4.r,
                    offset: Offset(0, -2.h),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: EdgeInsets.all(6.w),
                    decoration: BoxDecoration(
                      color: background.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Icon(Icons.rocket_launch,
                        color: background.white, size: 20.sp),
                  ),
                  SizedBox(width: 12.w),
                  Text(
                    'Start Chatting',
                    style: TextStyles.font16WhiteSemiBold().copyWith(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Icon(Icons.arrow_forward_ios,
                      color: background.white, size: 16.sp),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ===== Quick Actions (responsive aspect ratio) =====
  Widget _buildQuickActions() {
    final actions = [
      _ActionItem(Icons.school, 'Courses', SecondaryColors.fillblue, '📚'),
      _ActionItem(Icons.schedule, 'Schedule', SecondaryColors.fillgreen, '🗓️'),
      _ActionItem(Icons.quiz, 'Exams', warnings.warning, '📝'),
      _ActionItem(Icons.group, 'Study Groups', SecondaryColors.fillred, '👥'),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 420;
        final aspect = isWide ? 1.4 : 1.15;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Quick Access',
                  style: TextStyles.font24BlueBoldWeight().copyWith(
                        color: background.white,
                        fontSize: 22.sp,
                      ),
                ),
                SizedBox(width: 10.w),
                Icon(Icons.flash_on, color: warnings.warning, size: 20.sp),
              ],
            ),
            SizedBox(height: 16.h),
            GridView.builder(
              shrinkWrap: true,
              primary: false,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: aspect,
                crossAxisSpacing: 12.w,
                mainAxisSpacing: 12.h,
              ),
              itemCount: actions.length,
              itemBuilder: (context, index) =>
                  _buildModernActionCard(actions[index]),
            ),
          ],
        );
      },
    );
  }

  Widget _buildModernActionCard(_ActionItem action) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        
      },
      child: Container(
        constraints: BoxConstraints(minHeight: 120.h),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              background.white.withOpacity(0.15),
              background.white.withOpacity(0.05),
            ],
          ),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: action.color.withOpacity(0.3), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: action.color.withOpacity(0.12),
              blurRadius: 12.r,
              offset: Offset(0, 6.h),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              top: 0,
              right: 0,
              child: Container(
                width: 60.w,
                height: 60.h,
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [action.color.withOpacity(0.2), Colors.transparent],
                  ),
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(20.r),
                    bottomLeft: Radius.circular(40.r),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(action.emoji, style: TextStyle(fontSize: 22.sp)),
                      const Spacer(),
                      Container(
                        padding: EdgeInsets.all(6.w),
                        decoration: BoxDecoration(
                          color: action.color.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Icon(action.icon,
                            color: action.color, size: 18.sp),
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          action.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: background.white,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'Tap to explore',
                          style: TextStyle(
                            color: greyColors.grey40,
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== Trending =====
  Widget _buildTrendingTopics() {
    final topics = [
      '🔥 Registration',
      '⭐ Prerequisites',
      '📊 GPA',
      '🏆 Scholarships',
      '👨‍🏫 Professors',
      '📍 Campus',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Trending Now',
              style: TextStyles.font24BlueBoldWeight().copyWith(
                    color: background.white,
                    fontSize: 22.sp,
                  ),
            ),
            SizedBox(width: 8.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: SecondaryColors.fillred,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Text(
                'HOT',
                style: TextStyle(
                  color: background.white,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 20.h),
        SizedBox(
          height: 40.h,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: topics.length,
            itemBuilder: (context, index) => _buildTrendingChip(topics[index]),
          ),
        ),
      ],
    );
  }

  Widget _buildTrendingChip(String topic) {
    return Container(
      margin: EdgeInsets.only(right: 10.w),
      child: GestureDetector(
        onTap: () => HapticFeedback.lightImpact(),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                PrimaryColors.mainblue.withOpacity(0.2),
                PrimaryColors.mainblue80.withOpacity(0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: PrimaryColors.mainblue40.withOpacity(0.5)),
            boxShadow: [
              BoxShadow(
                color: PrimaryColors.mainblue.withOpacity(0.1),
                blurRadius: 8.r,
                offset: Offset(0, 4.h),
              ),
            ],
          ),
          child: Text(
            topic,
            style: TextStyle(
              color: background.white,
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  // ===== Live Stats =====
  Widget _buildLiveStats() {
    return Container(
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            background.white.withOpacity(0.1),
            background.white.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: background.white.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: PrimaryColors.mainblue.withOpacity(0.12),
            blurRadius: 12.r,
            offset: Offset(0, 6.h),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(6.w),
                decoration: BoxDecoration(
                  color: SecondaryColors.fillgreen.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Icon(Icons.trending_up,
                    color: SecondaryColors.fillgreen, size: 18.sp),
              ),
              SizedBox(width: 10.w),
              Text(
                'Live Statistics',
                style: TextStyle(
                  color: background.white,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Container(
                width: 6.w,
                height: 6.h,
                decoration: const BoxDecoration(
                  color: SecondaryColors.fillgreen,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem('15K+', 'Questions\nAnswered',
                  SecondaryColors.fillblue),
              _buildStatItem('24/7', 'Always\nOnline',
                  SecondaryColors.fillgreen),
              _buildStatItem('98%', 'Success\nRate', warnings.warning),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String number, String label, Color color) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Text(
            number,
            style: TextStyle(
              color: background.white,
              fontSize: 20.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: greyColors.grey40,
            fontSize: 11.sp,
            height: 1.3,
          ),
        ),
      ],
    );
  }

  // ===== Recent Activity =====
  Widget _buildRecentActivity() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: background.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: background.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.history, color: PrimaryColors.mainblue, size: 18.sp),
              SizedBox(width: 8.w),
              Text(
                'Recent Activity',
                style: TextStyle(
                  color: background.white,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          ...List.generate(3, (index) => _buildActivityItem(index)),
        ],
      ),
    );
  }

  Widget _buildActivityItem(int index) {
    final activities = [
      {
        'icon': Icons.assignment,
        'text': 'CS101 assignment deadline',
        'time': '2 min ago',
        'color': SecondaryColors.fillblue,
      },
      {
        'icon': Icons.event,
        'text': 'Physics lab schedule updated',
        'time': '1 hour ago',
        'color': SecondaryColors.fillgreen,
      },
      {
        'icon': Icons.announcement,
        'text': 'New scholarship available',
        'time': '3 hours ago',
        'color': warnings.warning,
      },
    ];

    final activity = activities[index];

    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: background.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: (activity['color'] as Color).withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(6.w),
            decoration: BoxDecoration(
              color: (activity['color'] as Color).withOpacity(0.2),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              activity['icon'] as IconData,
              color: activity['color'] as Color,
              size: 14.sp,
            ),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity['text'] as String,
                  style: TextStyle(
                    color: background.white,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  activity['time'] as String,
                  style: TextStyle(
                    color: greyColors.grey50,
                    fontSize: 11.sp,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios,
              color: greyColors.grey50, size: 12.sp),
        ],
      ),
    );
  }
}

class _ActionItem {
  final IconData icon;
  final String title;
  final Color color;
  final String emoji;
  const _ActionItem(this.icon, this.title, this.color, this.emoji);
}
