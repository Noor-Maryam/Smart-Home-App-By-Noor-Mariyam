import 'package:flutter/material.dart';

enum DeviceType {
  light,
  ac,
  tv,
  fan,
  speaker,
  thermostat,
  curtain,
  lock,
  camera,
}

class SmartDevice {
  final String id;
  final String name;
  final DeviceType type;
  final String room;
  final IconData icon;
  bool isOn;
  double value; // Brightness, temperature, volume, etc.
  final Color activeColor;
  final Color inactiveColor;
  
  SmartDevice({
    required this.id,
    required this.name,
    required this.type,
    required this.room,
    required this.icon,
    this.isOn = false,
    this.value = 0,
    this.activeColor = const Color(0xFF6C63FF),
    this.inactiveColor = const Color(0xFFE2E8F0),
  });
  
  SmartDevice copyWith({
    String? id,
    String? name,
    DeviceType? type,
    String? room,
    IconData? icon,
    bool? isOn,
    double? value,
    Color? activeColor,
    Color? inactiveColor,
  }) {
    return SmartDevice(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      room: room ?? this.room,
      icon: icon ?? this.icon,
      isOn: isOn ?? this.isOn,
      value: value ?? this.value,
      activeColor: activeColor ?? this.activeColor,
      inactiveColor: inactiveColor ?? this.inactiveColor,
    );
  }
  
  String get valueLabel {
    switch (type) {
      case DeviceType.light:
        return '${(value * 100).toInt()}%';
      case DeviceType.ac:
      case DeviceType.thermostat:
        return '${value.toInt()}°C';
      case DeviceType.fan:
        return 'Speed ${(value * 5).toInt()}';
      case DeviceType.speaker:
        return '${(value * 100).toInt()}%';
      default:
        return isOn ? 'On' : 'Off';
    }
  }
  
  String get deviceTypeLabel {
    switch (type) {
      case DeviceType.light:
        return 'Smart Light';
      case DeviceType.ac:
        return 'Air Conditioner';
      case DeviceType.tv:
        return 'Smart TV';
      case DeviceType.fan:
        return 'Smart Fan';
      case DeviceType.speaker:
        return 'Smart Speaker';
      case DeviceType.thermostat:
        return 'Thermostat';
      case DeviceType.curtain:
        return 'Smart Curtain';
      case DeviceType.lock:
        return 'Smart Lock';
      case DeviceType.camera:
        return 'Security Camera';
    }
  }
}
