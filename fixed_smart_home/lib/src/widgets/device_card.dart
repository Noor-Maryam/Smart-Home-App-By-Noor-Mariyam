import 'package:flutter/material.dart';
import '../models/device_model.dart';
import '../theme/app_colors.dart';

class DeviceCard extends StatelessWidget {
  final SmartDevice device;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final bool isDark;
  
  const DeviceCard({
    super.key,
    required this.device,
    required this.onTap,
    required this.onLongPress,
    this.isDark = false,
  });

  @override
  Widget build(BuildContext context) {
    final cardBg = isDark ? AppColors.darkCard : AppColors.cardBackground;
    final textPrimary = isDark ? AppColors.textWhite : AppColors.textPrimary;
    final textSecondary = isDark ? AppColors.textLight : AppColors.textSecondary;
    
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: device.isOn 
              ? device.activeColor.withOpacity(isDark ? 0.25 : 0.15)
              : cardBg,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: device.isOn 
                ? device.activeColor.withOpacity(0.3)
                : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: device.isOn 
                  ? device.activeColor.withOpacity(0.2)
                  : Colors.black.withOpacity(isDark ? 0.3 : 0.05),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: device.isOn 
                        ? device.activeColor
                        : (isDark ? Colors.white.withOpacity(0.1) : AppColors.textLight.withOpacity(0.2)),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    device.icon,
                    color: device.isOn 
                        ? Colors.white
                        : textSecondary,
                    size: 24,
                  ),
                ),
                _buildSwitch(),
              ],
            ),
            const SizedBox(height: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  device.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: device.isOn 
                        ? textPrimary
                        : textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  device.isOn ? device.valueLabel : 'Off',
                  style: TextStyle(
                    fontSize: 13,
                    color: device.isOn 
                        ? device.activeColor
                        : (isDark ? Colors.grey[500] : AppColors.textLight),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSwitch() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: 44,
      height: 24,
      decoration: BoxDecoration(
        color: device.isOn 
            ? device.activeColor
            : AppColors.textLight.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: AnimatedAlign(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        alignment: device.isOn 
            ? Alignment.centerRight
            : Alignment.centerLeft,
        child: Container(
          margin: const EdgeInsets.all(2),
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
