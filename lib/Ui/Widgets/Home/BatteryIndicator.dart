import 'package:flutter/material.dart';

class BatteryIndicator extends StatelessWidget {
  final double goldenPointsCredit;
  final int numberOfPoints;
  final VoidCallback? onFullTap;

  const BatteryIndicator({
    Key? key,
    required this.goldenPointsCredit,
    required this.numberOfPoints,
    this.onFullTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double percentage = (goldenPointsCredit / numberOfPoints).clamp(0.0, 1.0);
    Color fillColor;

    if (percentage >= 0.8) {
      fillColor = Colors.green;
    } else if (percentage >= 0.3) {
      fillColor = Colors.orange;
    } else {
      fillColor = Colors.red;
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        double batteryWidth = MediaQuery.of(context).size.width / 2;
        double batteryHeight = 60;

        Widget battery = Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: batteryWidth,
              height: batteryHeight,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 2),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  width: batteryWidth * percentage,
                  height: batteryHeight,
                  decoration: BoxDecoration(
                    color: fillColor,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            Text(
              '${(percentage * 100).toStringAsFixed(0)}%',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        );

        return Column(
          children: [
            percentage == 1.0
                ? GestureDetector(
              onTap: onFullTap,
              child: battery,
            )
                : battery,
            const SizedBox(height: 8),
            Text(
              'رصيدك: $goldenPointsCredit / $numberOfPoints نقطة',
              style: const TextStyle(fontSize: 12),
            ),
          ],
        );
      },
    );
  }
}
