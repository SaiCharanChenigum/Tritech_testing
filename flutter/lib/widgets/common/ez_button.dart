import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/theme/text_styles.dart';

class EzButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double? height;
  final Widget? trailingIcon;

  const EzButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
    this.trailingIcon,
  });

  @override
  State<EzButton> createState() => _EzButtonState();
}

class _EzButtonState extends State<EzButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        width: widget.width,
        height: widget.height ?? 56,
        decoration: BoxDecoration(
          color: _isHovered 
              ? (widget.backgroundColor ?? AppColors.primary).withAlpha(230)
              : (widget.backgroundColor ?? AppColors.primary),
          borderRadius: BorderRadius.circular(32),
          boxShadow: _isHovered 
              ? [BoxShadow(color: AppColors.primary.withAlpha(77), blurRadius: 12, offset: const Offset(0, 4))]
              : [],
        ),
        child: InkWell(
          onTap: widget.onPressed,
          borderRadius: BorderRadius.circular(32),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.text,
                  style: AppTextStyles.body(18, color: widget.textColor ?? AppColors.white, fontWeight: FontWeight.w600),
                ),
                if (widget.trailingIcon != null) ...[
                  const SizedBox(width: 8),
                  widget.trailingIcon!,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
