import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';
import '../models/device_model.dart';
import '../theme/app_colors.dart';
import '../utils/home_provider.dart';

class DeviceDetailScreen extends StatefulWidget {
  final SmartDevice device;
  
  const DeviceDetailScreen({super.key, required this.device});

  @override
  State<DeviceDetailScreen> createState() => _DeviceDetailScreenState();
}

class _DeviceDetailScreenState extends State<DeviceDetailScreen> 
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _controller.forward();
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeProvider>(
      builder: (context, homeProvider, child) {
        final device = homeProvider.getDeviceById(widget.device.id) ?? widget.device;
        
        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Column(
              children: [
                _buildAppBar(context, device),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        _buildDeviceIcon(device),
                        const SizedBox(height: 32),
                        _buildDeviceInfo(device),
                        const SizedBox(height: 32),
                        _buildPowerToggle(device, homeProvider),
                        const SizedBox(height: 32),
                        if (_hasValueControl(device.type))
                          _buildValueControl(device, homeProvider),
                        const SizedBox(height: 24),
                        _buildQuickActions(device, homeProvider),
                        const SizedBox(height: 24),
                        _buildSchedule(device),
                      ],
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

  Widget _buildAppBar(BuildContext context, SmartDevice device) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                color: AppColors.textPrimary,
                size: 20,
              ),
            ),
          ),
          Text(
            device.deviceTypeLabel,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          GestureDetector(
            onTap: () {},
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.more_vert,
                color: AppColors.textPrimary,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceIcon(SmartDevice device) {
    return FadeTransition(
      opacity: _controller,
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.8, end: 1).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeOut),
        ),
        child: Container(
          width: 160,
          height: 160,
          decoration: BoxDecoration(
            gradient: device.isOn
                ? LinearGradient(
                    colors: [
                      device.activeColor.withOpacity(0.2),
                      device.activeColor.withOpacity(0.05),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null,
            color: device.isOn ? null : AppColors.cardBackground,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: device.isOn
                    ? device.activeColor.withOpacity(0.3)
                    : Colors.black.withOpacity(0.1),
                blurRadius: 30,
                offset: const Offset(0, 15),
              ),
            ],
          ),
          child: Icon(
            device.icon,
            size: 64,
            color: device.isOn ? device.activeColor : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildDeviceInfo(SmartDevice device) {
    return Column(
      children: [
        Text(
          device.name,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: device.isOn
                ? device.activeColor.withOpacity(0.1)
                : AppColors.textLight.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            device.isOn ? 'Active • ${device.room}' : 'Inactive • ${device.room}',
            style: TextStyle(
              fontSize: 14,
              color: device.isOn ? device.activeColor : AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPowerToggle(SmartDevice device, HomeProvider homeProvider) {
    return GestureDetector(
      onTap: () => homeProvider.toggleDevice(device.id),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          gradient: device.isOn
              ? LinearGradient(
                  colors: [device.activeColor, device.activeColor.withOpacity(0.7)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: device.isOn ? null : AppColors.cardBackground,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: device.isOn
                  ? device.activeColor.withOpacity(0.4)
                  : Colors.black.withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Icon(
          Icons.power_settings_new,
          size: 40,
          color: device.isOn ? Colors.white : AppColors.textSecondary,
        ),
      ),
    );
  }

  Widget _buildValueControl(SmartDevice device, HomeProvider homeProvider) {
    String label = '';
    double min = 0, max = 1;
    
    switch (device.type) {
      case DeviceType.light:
        label = 'Brightness';
        min = 0;
        max = 1;
        break;
      case DeviceType.ac:
      case DeviceType.thermostat:
        label = 'Temperature';
        min = 16;
        max = 32;
        break;
      case DeviceType.fan:
        label = 'Speed';
        min = 0;
        max = 1;
        break;
      case DeviceType.speaker:
        label = 'Volume';
        min = 0;
        max = 1;
        break;
      default:
        return const SizedBox.shrink();
    }
    
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              Text(
                device.valueLabel,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: device.activeColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              CircularPercentIndicator(
                radius: 50,
                lineWidth: 10,
                percent: device.type == DeviceType.ac || device.type == DeviceType.thermostat
                    ? (device.value - min) / (max - min)
                    : device.value,
                progressColor: device.activeColor,
                backgroundColor: device.activeColor.withOpacity(0.2),
                circularStrokeCap: CircularStrokeCap.round,
                center: Icon(
                  device.icon,
                  color: device.activeColor,
                  size: 32,
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  children: [
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        trackHeight: 8,
                        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
                        overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
                        activeTrackColor: device.activeColor,
                        inactiveTrackColor: device.activeColor.withOpacity(0.2),
                        thumbColor: Colors.white,
                        overlayColor: device.activeColor.withOpacity(0.1),
                      ),
                      child: Slider(
                        value: device.value.clamp(min, max),
                        min: min,
                        max: max,
                        onChanged: device.isOn
                            ? (value) => homeProvider.setDeviceValue(device.id, value)
                            : null,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          device.type == DeviceType.ac || device.type == DeviceType.thermostat
                              ? '${min.toInt()}°C'
                              : 'Min',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        Text(
                          device.type == DeviceType.ac || device.type == DeviceType.thermostat
                              ? '${max.toInt()}°C'
                              : 'Max',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(SmartDevice device, HomeProvider homeProvider) {
    final actions = _getQuickActions(device.type);
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick Actions',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: actions.map((action) {
              return _buildActionButton(
                icon: action['icon'] as IconData,
                label: action['label'] as String,
                color: device.activeColor,
                onTap: () {},
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSchedule(SmartDevice device) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Schedule',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Add',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildScheduleItem('Turn On', '06:00 AM', true, device.activeColor),
          const SizedBox(height: 12),
          _buildScheduleItem('Turn Off', '10:00 PM', false, device.activeColor),
        ],
      ),
    );
  }

  Widget _buildScheduleItem(String action, String time, bool isActive, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isActive ? color.withOpacity(0.1) : AppColors.background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(
            isActive ? Icons.alarm_on : Icons.alarm_off,
            color: isActive ? color : AppColors.textSecondary,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  action,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isActive ? AppColors.textPrimary : AppColors.textSecondary,
                  ),
                ),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 12,
                    color: isActive ? color : AppColors.textLight,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: isActive,
            onChanged: (value) {},
            activeThumbColor: color,
          ),
        ],
      ),
    );
  }

  bool _hasValueControl(DeviceType type) {
    return type == DeviceType.light ||
           type == DeviceType.ac ||
           type == DeviceType.thermostat ||
           type == DeviceType.fan ||
           type == DeviceType.speaker;
  }

  List<Map<String, dynamic>> _getQuickActions(DeviceType type) {
    switch (type) {
      case DeviceType.light:
        return [
          {'icon': Icons.wb_sunny, 'label': 'Warm'},
          {'icon': Icons.brightness_6, 'label': 'Cool'},
          {'icon': Icons.nightlight, 'label': 'Night'},
        ];
      case DeviceType.ac:
      case DeviceType.thermostat:
        return [
          {'icon': Icons.ac_unit, 'label': 'Cool'},
          {'icon': Icons.whatshot, 'label': 'Heat'},
          {'icon': Icons.air, 'label': 'Fan'},
        ];
      case DeviceType.fan:
        return [
          {'icon': Icons.waves, 'label': 'Low'},
          {'icon': Icons.air, 'label': 'Medium'},
          {'icon': Icons.speed, 'label': 'High'},
        ];
      default:
        return [
          {'icon': Icons.power_settings_new, 'label': 'Power'},
          {'icon': Icons.timer, 'label': 'Timer'},
          {'icon': Icons.settings, 'label': 'Settings'},
        ];
    }
  }
}
