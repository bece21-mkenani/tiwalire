import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';

class DailyProgress extends StatelessWidget {
  final int completed;
  final int total;

  const DailyProgress({
    super.key,
    required this.completed,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.orange[200],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.star, color: Colors.amber),
          const SizedBox(width: 8),
          ImosysTextWidget(
            text: 'Daily Goal: $completed/$total lessons completed!',
            align: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
