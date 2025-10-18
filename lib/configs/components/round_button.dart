import 'package:flutter/material.dart';
import 'package:flutter_bloc_clean_coding/configs/components/loading_widget.dart';
import '../color/color.dart';

class RoundButton extends StatelessWidget {
  final String title;
  final bool loading;
  final VoidCallback onPress;
  final Color? color;
  final double? height;
  final double? width;
  final double borderRadius;
  final TextStyle? textStyle;
  final IconData? icon;

  const RoundButton({
    super.key,
    required this.title,
    this.loading = false,
    required this.onPress,
    this.color,
    this.height,
    this.width,
    this.borderRadius = 30,
    this.textStyle,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      height: height ?? 50,
      width: width ?? double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? Colors.blueAccent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          elevation: 5,
          shadowColor: (color ?? Colors.blueAccent).withOpacity(0.4),
        ),
        onPressed: loading ? null : onPress,
        child: loading
            ? const LoadingWidget()
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, color: AppColors.whiteColor, size: 20),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    title,
                    style:
                        textStyle ??
                        const TextStyle(
                          color: AppColors.whiteColor,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                  ),
                ],
              ),
      ),
    );
  }
}
