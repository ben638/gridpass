import 'package:flutter/material.dart';

import 'package:gridpass/core/theme/app_theme.dart';
import '../data/pit_stop_model.dart';

class DriverSelector extends StatelessWidget {
  final List<DriverTelemetryModel> telemetry;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const DriverSelector({
    super.key,
    required this.telemetry,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 68,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        physics: const BouncingScrollPhysics(),
        itemCount: telemetry.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final driver = telemetry[index].driver;
          final isSelected = index == selectedIndex;

          return GestureDetector(
            onTap: () => onSelected(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 88,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? driver.color.withValues(alpha: 0.18) : AppTheme.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isSelected ? driver.color : AppTheme.borderSubtle,
                  width: isSelected ? 1.8 : 1
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '#${driver.number}',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: driver.color
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        width: 3,
                        height: 18,
                        decoration: BoxDecoration(
                          color: driver.color,
                          borderRadius: BorderRadius.circular(2)
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          driver.initials,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.5,
                            color: isSelected ? Colors.white : AppTheme.textMuted
                          ),
                        ),
                      ),
                    ],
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