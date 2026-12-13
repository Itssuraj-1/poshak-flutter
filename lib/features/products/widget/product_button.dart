import 'package:material_ui/material_ui.dart';
import 'package:poshak_flutter/core/theme/app_colors.dart';

class ProductButton extends StatelessWidget {
  final String? title;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final bool isSelected;
  final VoidCallback onTap;

  const ProductButton({
    super.key,
    this.title,
    this.leadingIcon,
    this.trailingIcon,
    this.isSelected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF80451F)
              : AppColors.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leadingIcon != null) ...[
              Icon(
                leadingIcon,
                size: 16,
                color: isSelected ? Colors.white : Colors.black,
              ),
              const SizedBox(width: 6),
            ],

            if (title != null)
              Text(
                title!,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : Colors.black,
                ),
              ),

            if (trailingIcon != null) ...[
              const SizedBox(width: 6),
              Icon(
                trailingIcon,
                size: 16,
                color: isSelected ? Colors.white : Colors.black,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
