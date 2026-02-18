import 'package:flutter/material.dart';
import 'package:ezstaf/core/constants/asset_paths.dart';
import 'package:ezstaf/features/auth/presentation/widgets/hero_illustration.dart';

class AuthScaffold extends StatefulWidget {
  final Widget child;

  const AuthScaffold({
    super.key,
    required this.child,
  });

  @override
  State<AuthScaffold> createState() => _AuthScaffoldState();
}

class _AuthScaffoldState extends State<AuthScaffold> {
  late final ValueNotifier<HeroState> _heroStateNotifier;

  @override
  void initState() {
    super.initState();
    _heroStateNotifier = ValueNotifier(HeroState.initial);
  }

  @override
  void dispose() {
    _heroStateNotifier.dispose();
    super.initState();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4FF),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 1024;
          // Calculate ratios for Scale - based on desktop design width 1440
          const double designWidth = 1440;
          final double scale = isDesktop ? constraints.maxWidth / designWidth : 1.0;

          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: Stack(
                children: [
                  // 1. Background Image
                  Positioned.fill(
                    child: Image.asset(
                      AssetPaths.signupBg,
                      fit: BoxFit.cover,
                      alignment: Alignment.center,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(color: const Color(0xFFF3F4FF));
                      },
                    ),
                  ),

                  // 2. Main Content
                  HeroStateProvider(
                    notifier: _heroStateNotifier,
                    child: Builder(builder: (context) {
                      if (isDesktop) {
                        // Desktop Layout: Row
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Left Column: Hero Illustration
                            Expanded(
                              flex: 1,
                              child: Padding(
                                padding: EdgeInsets.only(top: 100 * scale),
                                child: HeroIllustration(
                                  scale: scale,
                                  stateNotifier: _heroStateNotifier,
                                ),
                              ),
                            ),
                            // Right Column: Card Content
                            Expanded(
                              flex: 1,
                              child: Align(
                                alignment: Alignment.topLeft,
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    left: 50 * scale, // Adjusted spacing
                                    top: 140 * scale,
                                    bottom: 50,
                                  ),
                                  child: SizedBox(
                                    width: 560 * scale,
                                    child: widget.child,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      } else {
                        // Mobile/Tablet Layout: Column
                        return Column(
                          children: [
                            const SizedBox(height: 40),
                            // Top: Hero Illustration (Scaled down for mobile)
                            HeroIllustration(
                              scale: 0.8,
                              isMobile: true,
                              stateNotifier: _heroStateNotifier,
                            ),
                            const SizedBox(height: 20),
                            // Bottom: Card Content
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(maxWidth: 500),
                                child: widget.child,
                              ),
                            ),
                          ],
                        );
                      }
                    }),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// A simple InheritedWidget to provide the HeroState notifier to child widgets
class HeroStateProvider extends InheritedWidget {
  final ValueNotifier<HeroState> notifier;

  const HeroStateProvider({
    super.key,
    required this.notifier,
    required super.child,
  });

  static ValueNotifier<HeroState>? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<HeroStateProvider>()?.notifier;
  }

  @override
  bool updateShouldNotify(HeroStateProvider oldWidget) => notifier != oldWidget.notifier;
}
