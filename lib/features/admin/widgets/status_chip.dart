import 'package:material_ui/material_ui.dart';
import '../models/admin_models.dart';

class StatusChip extends StatelessWidget {
  final String text;
  final Color color;

  const StatusChip({super.key, required this.text, required this.color});

  StatusChip.order(OrderStatus status, {super.key})
    : text = status.label,
      color = switch (status) {
        OrderStatus.pending => Colors.orange.shade900,
        OrderStatus.packed => Colors.indigo,
        OrderStatus.shipped => Colors.blue.shade800,
        OrderStatus.delivered => Colors.green.shade800,
        OrderStatus.cancelled => Colors.red.shade800,
      };

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Text(
      text,
      style: TextStyle(
        color: color,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
