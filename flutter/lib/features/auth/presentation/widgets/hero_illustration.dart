import 'package:flutter/material.dart';
import 'package:ezstaf/core/constants/asset_paths.dart';

class HeroState {
  final List<String> messages;
  final List<Color> bubbleColors;

  const HeroState({
    required this.messages,
    required this.bubbleColors,
  });

  static const initial = HeroState(
    messages: [
      'I landed a job in 2 days 😮',
      'Get your job faster, start now',
    ],
    bubbleColors: [
      Color(0xFFE5EBFB),
      Color(0xFFEBF0FE),
    ],
  );

  static const otpVerified = HeroState(
    messages: [
      'Aadhaar verified. No fake recruiters',
      'Apply safely with confidence',
    ],
    bubbleColors: [
      Color(0xFFE5FBEE),
      Color(0xFFEBFEEF),
    ],
  );
}

class HeroIllustration extends StatelessWidget {
  final double scale;
  final bool isMobile;
  final ValueNotifier<HeroState>? stateNotifier;

  const HeroIllustration({
    super.key,
    required this.scale,
    this.isMobile = false,
    this.stateNotifier,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<HeroState>(
      valueListenable: stateNotifier ?? ValueNotifier(HeroState.initial),
      builder: (context, state, child) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final double height = isMobile ? 400 : 600 * scale;
            
            return SizedBox(
              height: height,
              width: double.infinity,
              child: Stack(
                alignment: isMobile ? Alignment.bottomCenter : Alignment.centerLeft,
                clipBehavior: Clip.none,
                children: [
                  // 1. Decorative Blob Background
                  Positioned(
                    left: isMobile ? -50 : 20 * scale,
                    bottom: isMobile ? -20 : 0,
                    child: _BlobBackground(
                      width: (isMobile ? 350 : 580) * scale,
                      height: (isMobile ? 350 : 580) * scale,
                    ),
                  ),

                  // 2. Chameleon Avatar
                  Positioned(
                    left: isMobile ? null : 120 * scale,
                    bottom: isMobile ? 20 : 50 * scale,
                    child: Image.asset(
                      AssetPaths.avatar1,
                      width: (isMobile ? 300 : 550) * scale,
                      height: (isMobile ? 300 : 550) * scale,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const SizedBox.shrink(),
                    ),
                  ),

                  // 3. Dynamic Bubbles
                  ...List.generate(state.messages.length, (index) {
                    // Positioning relative to avatar: 
                    // Bubble 0 is top-left, Bubble 1 is slightly below and right of Bubble 0
                    final double topOffset = (isMobile ? 0 : 80 * scale) + (index * 70 * scale);
                    final double leftOffset = (isMobile ? 10 : 60 * scale) + (index * 40 * scale);

                    return Positioned(
                      top: topOffset,
                      left: leftOffset,
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 500),
                        transitionBuilder: (Widget child, Animation<double> animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0, 0.2),
                                end: Offset.zero,
                              ).animate(animation),
                              child: child,
                            ),
                          );
                        },
                        child: _ChatBubble(
                          key: ValueKey('${state.messages[index]}_$index'),
                          text: state.messages[index],
                          backgroundColor: state.bubbleColors[index],
                          scale: scale,
                          isMobile: isMobile,
                        ),
                      ),
                    );
                  }),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _BlobBackground extends StatelessWidget {
  final double width;
  final double height;

  const _BlobBackground({required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            const Color(0xFFD1D1FF).withOpacity(0.4),
            const Color(0xFFD1D1FF).withOpacity(0.0),
          ],
        ),
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final double scale;
  final bool isMobile;

  const _ChatBubble({
    required this.text,
    required this.backgroundColor,
    required this.scale,
    required this.isMobile,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final double fontSize = (isMobile ? 14 : 16) * (isMobile ? 1.0 : scale);
    
    return Container(
      constraints: BoxConstraints(
        maxWidth: (isMobile ? 250 : 400) * scale,
      ),
      padding: EdgeInsets.symmetric(
        horizontal: (isMobile ? 20 : 28) * scale,
        vertical: (isMobile ? 12 : 18) * scale,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
          bottomRight: Radius.circular(32),
          bottomLeft: Radius.circular(4),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w500,
          fontSize: fontSize,
          height: 1.2,
          letterSpacing: 0,
          color: const Color(0xFF252525),
        ),
      ),
    );
  }
}
