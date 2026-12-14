import 'package:finance_ui/core/routing/app_routes.dart'; // عدّل المسار لو مختلف
import 'package:finance_ui/core/styling/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  // غيّر الاسم ده لاسم تطبيقك
  static const String _appName = 'Finance';

  static const Duration _typingDelay = Duration(milliseconds: 350);
  static const Duration _typingDuration = Duration(milliseconds: 1000);
  static final Duration _titleTotal = _typingDelay + _typingDuration;
  static const Duration _pulseDuration = Duration(milliseconds: 1100);
  static const Duration _splashDuration = Duration(milliseconds: 2500);

  late final AnimationController _logoController;
  late final AnimationController _titleController;
  late final Animation<double> _logoScale;
  late final Animation<double> _titleTyping;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(vsync: this, duration: _pulseDuration)
      ..repeat();

    _logoScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 1.0,
          end: 1.08,
        ).chain(CurveTween(curve: Curves.easeInOutSine)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween<double>(
          begin: 1.08,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeInOutSine)),
        weight: 50,
      ),
    ]).animate(_logoController);

    _titleController = AnimationController(vsync: this, duration: _titleTotal);

    _titleTyping = CurvedAnimation(
      parent: _titleController,
      curve: Interval(
        _typingDelay.inMilliseconds / _titleTotal.inMilliseconds,
        1.0,
        curve: Curves.linear,
      ),
    );

    _titleController.forward();
    _navigateNext();
  }

  Future<void> _navigateNext() async {
    await Future<void>.delayed(_splashDuration);
    if (!mounted) return;

    context.go(AppRoutes.onBordingScreen);
  }

  @override
  void dispose() {
    _logoController.dispose();
    _titleController.dispose();
    super.dispose();
  }

  Widget _buildLogo() {
    final size = 120.w;

    // لو عندك لوجو صورة، استبدل الـ Container بـ:
    // Image.asset(AppAssets.logo, width: size, height: size, fit: BoxFit.contain)
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32.r),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryColor.withOpacity(0.85),
            AppColors.primaryColor,
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withOpacity(0.30),
            blurRadius: 28.r,
            offset: Offset(0, 12.h),
          ),
        ],
      ),
      child: Icon(
        Icons.account_balance_wallet_rounded,
        size: 56.w,
        color: AppColors.whiteColor,
      ),
    );
  }

  Widget _buildTypingTitle() {
    final style = TextStyle(
      fontSize: 30.sp,
      fontWeight: FontWeight.bold,
      letterSpacing: 0.5,
      color: AppColors.primaryColor,
    );

    return AnimatedBuilder(
      animation: _titleTyping,
      builder: (context, _) {
        final count = (_titleTyping.value * _appName.length)
            .round()
            .clamp(0, _appName.length)
            .toInt();

        // الحروف اللي لسه ماظهرتش شفافة بس واخدة مكانها فالنص ما بيتحركش
        return Directionality(
          textDirection: TextDirection.ltr,
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(text: _appName.substring(0, count), style: style),
                TextSpan(
                  text: _appName.substring(count),
                  style: style.copyWith(color: Colors.transparent),
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final logoSize = 120.w;
    final titleGap = 28.h;

    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final centerY = constraints.maxHeight / 2;

          return Stack(
            children: [
              Center(
                child: ScaleTransition(scale: _logoScale, child: _buildLogo()),
              ),
              Positioned(
                top: centerY + (logoSize / 2) + titleGap,
                left: 0,
                right: 0,
                child: _buildTypingTitle(),
              ),
            ],
          );
        },
      ),
    );
  }
}
