import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ezstaf/core/constants/app_colors.dart';
import 'package:ezstaf/features/auth/presentation/widgets/hero_illustration.dart';
import 'package:ezstaf/features/auth/presentation/widgets/auth_scaffold.dart';

class SignupFormContent extends StatefulWidget {
  const SignupFormContent({super.key});

  @override
  State<SignupFormContent> createState() => _SignupFormContentState();
}

class _SignupFormContentState extends State<SignupFormContent> {
  bool isPhoneSelected = true;

  @override
  void initState() {
    super.initState();
    // Use addPostFrameCallback to avoid updating during build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      HeroStateProvider.of(context)?.value = HeroState.initial;
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        // Ratios based on 560px width
        final double padding = w * 0.085; // ~48px
        final double gapSmall = 16; 
        final double gapMedium = 24;
        final double gapLarge = 32;
        
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.fromLTRB(padding, padding / 1.5, padding, padding / 1.5),
            child: Column(
              mainAxisSize: MainAxisSize.min, // Content-driven height
              crossAxisAlignment: CrossAxisAlignment.stretch, // Full width for children
              children: [
                // 1. Header Section
                Center(
                  child: Column(
                    children: [
                      Text(
                        'Welcome',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontWeight: FontWeight.w700,
                          fontSize: w * 0.084, // ~47px
                          height: 1.2,
                          letterSpacing: 0,
                          color: const Color(0xFF252525),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3F4FF),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.person_outline, size: 16, color: AppColors.primary),
                            const SizedBox(width: 8),
                            const Text(
                              'Candidate sign up',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: gapLarge),

                // 2. Phone/Email Toggle (Segmented Control)
                Center(
                  child: Container(
                    width: w * 0.7, // Responsive width for toggle
                    constraints: const BoxConstraints(maxWidth: 320),
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEEEEFF),
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(color: const Color(0xFFC6C6FF), width: 0.5),
                    ),
                    child: Row(
                      children: [
                        _buildToggleButton('Phone', Icons.phone, isPhoneSelected, () {
                          setState(() => isPhoneSelected = true);
                        }),
                        const SizedBox(width: 4),
                        _buildToggleButton('Email', Icons.email, !isPhoneSelected, () {
                          setState(() => isPhoneSelected = false);
                        }),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: gapMedium),

                // 3. Input Field with Floating Label
                TextFormField(
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: Color(0xFF252525),
                  ),
                  decoration: InputDecoration(
                    labelText: isPhoneSelected ? 'Mobile Number' : 'Email Address',
                    hintText: isPhoneSelected ? 'Enter mobile number' : 'Enter email address',
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Color(0xFF8E8E8E)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: Color(0xFF8E8E8E)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: const BorderSide(color: AppColors.primary, width: 2),
                    ),
                    labelStyle: const TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF8E8E8E),
                    ),
                  ),
                ),
                SizedBox(height: gapSmall),

                // 4. Get OTP Button (Full Width)
                Container(
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(32),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(32),
                      onTap: () {
                        HeroStateProvider.of(context)?.value = HeroState.otpVerified;
                        context.push('/verify-identity');
                      },
                      child: const Center(
                        child: Text(
                          'Get OTP',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: gapMedium),

                // 5. Verification Text
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.verified_user_outlined, size: 14, color: Color(0xFF494949)),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        'Aadhaar-linked number for instant verification',
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 13,
                          color: Color(0xFF494949),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: gapLarge),

                // 6. Divider with Text
                Row(
                  children: [
                    Expanded(child: Container(height: 1, color: const Color(0xFFE0E0E0))),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'I already have an account?',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w400,
                          fontSize: 13,
                          color: const Color(0xFF494949),
                        ),
                      ),
                    ),
                    Expanded(child: Container(height: 1, color: const Color(0xFFE0E0E0))),
                  ],
                ),
                SizedBox(height: gapMedium),

                // 7. Log In Button (Full Width, Outlined)
                Container(
                  height: 56,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(color: const Color(0xFF252525), width: 1),
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(32),
                      onTap: () {
                        // Navigate to login
                      },
                      child: const Center(
                        child: Text(
                          'Log in',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Color(0xFF252525),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                
                SizedBox(height: gapLarge),

                // 8. Help Link
                Center(
                  child: InkWell(
                    onTap: () {},
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.help_outline, size: 14, color: Color(0xFF494949)),
                          const SizedBox(width: 4),
                          const Text(
                            'Need Help?',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
                              color: Color(0xFF494949),
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildToggleButton(String label, IconData icon, bool isActive, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 40,
          decoration: BoxDecoration(
            color: isActive ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(28),
            boxShadow: isActive
                ? [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))]
                : null,
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 16,
                color: isActive ? const Color(0xFF252525) : const Color(0xFF494949),
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: isActive ? const Color(0xFF252525) : const Color(0xFF494949),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
