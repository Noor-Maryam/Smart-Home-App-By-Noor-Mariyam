import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'device_model.dart';
import 'room_model.dart';

class SampleData {
  // Living Room Devices
  static List<SmartDevice> livingRoomDevices = [
    SmartDevice(
      id: 'lr_light_1',
      name: 'Main Light',
      type: DeviceType.light,
      room: 'Living Room',
      icon: Icons.lightbulb_outline,
      isOn: true,
      value: 0.8,
      activeColor: AppColors.lightOn,
    ),
    SmartDevice(
      id: 'lr_ac_1',
      name: 'Air Conditioner',
      type: DeviceType.ac,
      room: 'Living Room',
      icon: Icons.ac_unit,
      isOn: true,
      value: 24,
      activeColor: AppColors.acOn,
    ),
    SmartDevice(
      id: 'lr_tv_1',
      name: 'Smart TV',
      type: DeviceType.tv,
      room: 'Living Room',
      icon: Icons.tv,
      isOn: false,
      activeColor: AppColors.tvOn,
    ),
    SmartDevice(
      id: 'lr_speaker_1',
      name: 'Home Speaker',
      type: DeviceType.speaker,
      room: 'Living Room',
      icon: Icons.speaker,
      isOn: true,
      value: 0.5,
      activeColor: AppColors.primary,
    ),
  ];

  // Bedroom Devices
  static List<SmartDevice> bedroomDevices = [
    SmartDevice(
      id: 'br_light_1',
      name: 'Ceiling Light',
      type: DeviceType.light,
      room: 'Bedroom',
      icon: Icons.lightbulb_outline,
      isOn: false,
      value: 0.5,
      activeColor: AppColors.lightOn,
    ),
    SmartDevice(
      id: 'br_fan_1',
      name: 'Fan',
      type: DeviceType.fan,
      room: 'Bedroom',
      icon: Icons.toys,
      isOn: true,
      value: 0.6,
      activeColor: AppColors.fanOn,
    ),
    SmartDevice(
      id: 'br_ac_1',
      name: 'AC',
      type: DeviceType.ac,
      room: 'Bedroom',
      icon: Icons.ac_unit,
      isOn: true,
      value: 22,
      activeColor: AppColors.acOn,
    ),
    SmartDevice(
      id: 'br_curtain_1',
      name: 'Smart Curtain',
      type: DeviceType.curtain,
      room: 'Bedroom',
      icon: Icons.blinds,
      isOn: false,
      activeColor: AppColors.primary,
    ),
  ];

  // Kitchen Devices
  static List<SmartDevice> kitchenDevices = [
    SmartDevice(
      id: 'kt_light_1',
      name: 'Kitchen Light',
      type: DeviceType.light,
      room: 'Kitchen',
      icon: Icons.lightbulb_outline,
      isOn: true,
      value: 1.0,
      activeColor: AppColors.lightOn,
    ),
    SmartDevice(
      id: 'kt_camera_1',
      name: 'Security Camera',
      type: DeviceType.camera,
      room: 'Kitchen',
      icon: Icons.videocam,
      isOn: true,
      activeColor: AppColors.error,
    ),
  ];

  // Bathroom Devices
  static List<SmartDevice> bathroomDevices = [
    SmartDevice(
      id: 'bt_light_1',
      name: 'Bathroom Light',
      type: DeviceType.light,
      room: 'Bathroom',
      icon: Icons.lightbulb_outline,
      isOn: false,
      value: 0.7,
      activeColor: AppColors.lightOn,
    ),
    SmartDevice(
      id: 'bt_fan_1',
      name: 'Exhaust Fan',
      type: DeviceType.fan,
      room: 'Bathroom',
      icon: Icons.toys,
      isOn: false,
      value: 0.5,
      activeColor: AppColors.fanOn,
    ),
  ];

  // Garage Devices
  static List<SmartDevice> garageDevices = [
    SmartDevice(
      id: 'gr_light_1',
      name: 'Garage Light',
      type: DeviceType.light,
      room: 'Garage',
      icon: Icons.lightbulb_outline,
      isOn: false,
      value: 1.0,
      activeColor: AppColors.lightOn,
    ),
    SmartDevice(
      id: 'gr_lock_1',
      name: 'Smart Lock',
      type: DeviceType.lock,
      room: 'Garage',
      icon: Icons.lock,
      isOn: true,
      activeColor: AppColors.success,
    ),
    SmartDevice(
      id: 'gr_camera_1',
      name: 'Garage Camera',
      type: DeviceType.camera,
      room: 'Garage',
      icon: Icons.videocam,
      isOn: true,
      activeColor: AppColors.error,
    ),
  ];

  // All Rooms
  static List<Room> rooms = [
    Room(
      id: 'living_room',
      name: 'Living Room',
      icon: Icons.weekend,
      color: AppColors.livingRoom,
      devices: livingRoomDevices,
      temperature: 24.5,
      humidity: 45,
    ),
    Room(
      id: 'bedroom',
      name: 'Bedroom',
      icon: Icons.bed,
      color: AppColors.bedroom,
      devices: bedroomDevices,
      temperature: 22.0,
      humidity: 50,
    ),
    Room(
      id: 'kitchen',
      name: 'Kitchen',
      icon: Icons.kitchen,
      color: AppColors.kitchen,
      devices: kitchenDevices,
      temperature: 26.0,
      humidity: 55,
    ),
    Room(
      id: 'bathroom',
      name: 'Bathroom',
      icon: Icons.bathtub,
      color: AppColors.bathroom,
      devices: bathroomDevices,
      temperature: 23.0,
      humidity: 70,
    ),
    Room(
      id: 'garage',
      name: 'Garage',
      icon: Icons.garage,
      color: AppColors.garage,
      devices: garageDevices,
      temperature: 28.0,
      humidity: 40,
    ),
  ];

  // Get all devices
  static List<SmartDevice> get allDevices {
    final List<SmartDevice> all = [];
    for (var room in rooms) {
      all.addAll(room.devices);
    }
    return all;
  }

  // Get active devices count
  static int get activeDevicesCount {
    return allDevices.where((d) => d.isOn).length;
  }

  // Get total devices count
  static int get totalDevicesCount {
    return allDevices.length;
  }
}
