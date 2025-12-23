import 'package:flutter/material.dart';
import 'device_model.dart';

class Room {
  final String id;
  final String name;
  final IconData icon;
  final Color color;
  final String image;
  final List<SmartDevice> devices;
  final double temperature;
  final double humidity;
  
  Room({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    this.image = '',
    List<SmartDevice>? devices,
    this.temperature = 24.0,
    this.humidity = 50.0,
  }) : devices = devices ?? [];
  
  int get activeDevicesCount => devices.where((d) => d.isOn).length;
  
  int get totalDevicesCount => devices.length;
  
  Room copyWith({
    String? id,
    String? name,
    IconData? icon,
    Color? color,
    String? image,
    List<SmartDevice>? devices,
    double? temperature,
    double? humidity,
  }) {
    return Room(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      image: image ?? this.image,
      devices: devices ?? this.devices,
      temperature: temperature ?? this.temperature,
      humidity: humidity ?? this.humidity,
    );
  }
}
