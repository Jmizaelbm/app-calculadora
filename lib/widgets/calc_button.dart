import 'package:flutter/material.dart';

class CalcButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color? color;
  final Color? textColor;
  final int flex;

  const CalcButton({
    Key? key,
    required this.label,
    required this.onTap,
    this.color,
    this.textColor,
    this.flex = 1,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final btn = ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color ?? Theme.of(context).colorScheme.secondary.withValues(alpha: 0.06),
        foregroundColor: textColor ?? Theme.of(context).textTheme.bodyLarge!.color,
        padding: const EdgeInsets.all(20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
      ),
    );

    if (flex == 1) return btn;
    return Expanded(flex: flex, child: btn);
  }
}
