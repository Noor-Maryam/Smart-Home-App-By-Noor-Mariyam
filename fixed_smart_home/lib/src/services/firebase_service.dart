import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/device_model.dart';
import '../models/room_model.dart';
import 'package:flutter/material.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Auth state stream
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Sign Up
  Future<UserCredential?> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Update display name
      await userCredential.user?.updateDisplayName(name);

      // Create user document in Firestore
      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'name': name,
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
        'isDarkMode': false,
        'homeTemperature': 24.0,
        'homeHumidity': 50.0,
      });

      // Initialize default rooms and devices for the user
      await _initializeDefaultData(userCredential.user!.uid);

      return userCredential;
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'Sign up failed';
    }
  }

  // Sign In
  Future<UserCredential?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw e.message ?? 'Sign in failed';
    }
  }

  // Sign Out
  Future<void> signOut() async {
    await _auth.signOut();
  }

  // Reset Password
  Future<void> resetPassword(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  // Get user data
  Future<Map<String, dynamic>?> getUserData() async {
    if (currentUser == null) return null;
    
    final DocumentSnapshot doc = await _firestore
        .collection('users')
        .doc(currentUser!.uid)
        .get();
    
    return doc.data() as Map<String, dynamic>?;
  }

  // Update user settings
  Future<void> updateUserSettings({
    bool? isDarkMode,
    double? homeTemperature,
    String? name,
  }) async {
    if (currentUser == null) return;

    final Map<String, dynamic> updates = {};
    if (isDarkMode != null) updates['isDarkMode'] = isDarkMode;
    if (homeTemperature != null) updates['homeTemperature'] = homeTemperature;
    if (name != null) updates['name'] = name;

    await _firestore
        .collection('users')
        .doc(currentUser!.uid)
        .update(updates);
  }

  // Get rooms stream
  Stream<List<Map<String, dynamic>>> getRoomsStream() {
    if (currentUser == null) return Stream.value([]);

    return _firestore
        .collection('users')
        .doc(currentUser!.uid)
        .collection('rooms')
        .orderBy('order')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => {'id': doc.id, ...doc.data()})
            .toList());
  }

  // Get devices for a room
  Stream<List<Map<String, dynamic>>> getDevicesStream(String roomId) {
    if (currentUser == null) return Stream.value([]);

    return _firestore
        .collection('users')
        .doc(currentUser!.uid)
        .collection('rooms')
        .doc(roomId)
        .collection('devices')
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => {'id': doc.id, ...doc.data()})
            .toList());
  }

  // Update device state
  Future<void> updateDevice({
    required String roomId,
    required String deviceId,
    bool? isOn,
    double? value,
  }) async {
    if (currentUser == null) return;

    final Map<String, dynamic> updates = {};
    if (isOn != null) updates['isOn'] = isOn;
    if (value != null) updates['value'] = value;
    updates['updatedAt'] = FieldValue.serverTimestamp();

    await _firestore
        .collection('users')
        .doc(currentUser!.uid)
        .collection('rooms')
        .doc(roomId)
        .collection('devices')
        .doc(deviceId)
        .update(updates);
  }

  // Initialize default data for new users
  Future<void> _initializeDefaultData(String userId) async {
    final batch = _firestore.batch();

    // Living Room
    final livingRoomRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('rooms')
        .doc('living_room');
    
    batch.set(livingRoomRef, {
      'name': 'Living Room',
      'icon': 'weekend',
      'color': 0xFF6C63FF,
      'temperature': 24.5,
      'humidity': 45,
      'order': 0,
    });

    // Living Room Devices
    final livingRoomDevices = [
      {
        'id': 'lr_light_1',
        'name': 'Main Light',
        'type': 'light',
        'icon': 'lightbulb_outline',
        'isOn': true,
        'value': 0.8,
        'activeColor': 0xFFFFD93D,
      },
      {
        'id': 'lr_ac_1',
        'name': 'Air Conditioner',
        'type': 'ac',
        'icon': 'ac_unit',
        'isOn': true,
        'value': 24,
        'activeColor': 0xFF4FD1C5,
      },
      {
        'id': 'lr_tv_1',
        'name': 'Smart TV',
        'type': 'tv',
        'icon': 'tv',
        'isOn': false,
        'value': 0,
        'activeColor': 0xFF9F7AEA,
      },
      {
        'id': 'lr_speaker_1',
        'name': 'Home Speaker',
        'type': 'speaker',
        'icon': 'speaker',
        'isOn': true,
        'value': 0.5,
        'activeColor': 0xFF6C63FF,
      },
    ];

    for (var device in livingRoomDevices) {
      final deviceRef = livingRoomRef.collection('devices').doc(device['id'] as String);
      batch.set(deviceRef, device);
    }

    // Bedroom
    final bedroomRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('rooms')
        .doc('bedroom');
    
    batch.set(bedroomRef, {
      'name': 'Bedroom',
      'icon': 'bed',
      'color': 0xFF9F7AEA,
      'temperature': 22.0,
      'humidity': 50,
      'order': 1,
    });

    final bedroomDevices = [
      {
        'id': 'br_light_1',
        'name': 'Ceiling Light',
        'type': 'light',
        'icon': 'lightbulb_outline',
        'isOn': false,
        'value': 0.5,
        'activeColor': 0xFFFFD93D,
      },
      {
        'id': 'br_fan_1',
        'name': 'Fan',
        'type': 'fan',
        'icon': 'toys',
        'isOn': true,
        'value': 0.6,
        'activeColor': 0xFF63B3ED,
      },
      {
        'id': 'br_ac_1',
        'name': 'AC',
        'type': 'ac',
        'icon': 'ac_unit',
        'isOn': true,
        'value': 22,
        'activeColor': 0xFF4FD1C5,
      },
      {
        'id': 'br_curtain_1',
        'name': 'Smart Curtain',
        'type': 'curtain',
        'icon': 'blinds',
        'isOn': false,
        'value': 0,
        'activeColor': 0xFF6C63FF,
      },
    ];

    for (var device in bedroomDevices) {
      final deviceRef = bedroomRef.collection('devices').doc(device['id'] as String);
      batch.set(deviceRef, device);
    }

    // Kitchen
    final kitchenRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('rooms')
        .doc('kitchen');
    
    batch.set(kitchenRef, {
      'name': 'Kitchen',
      'icon': 'kitchen',
      'color': 0xFFED8936,
      'temperature': 26.0,
      'humidity': 55,
      'order': 2,
    });

    final kitchenDevices = [
      {
        'id': 'kt_light_1',
        'name': 'Kitchen Light',
        'type': 'light',
        'icon': 'lightbulb_outline',
        'isOn': true,
        'value': 1.0,
        'activeColor': 0xFFFFD93D,
      },
      {
        'id': 'kt_camera_1',
        'name': 'Security Camera',
        'type': 'camera',
        'icon': 'videocam',
        'isOn': true,
        'value': 0,
        'activeColor': 0xFFF56565,
      },
    ];

    for (var device in kitchenDevices) {
      final deviceRef = kitchenRef.collection('devices').doc(device['id'] as String);
      batch.set(deviceRef, device);
    }

    // Bathroom
    final bathroomRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('rooms')
        .doc('bathroom');
    
    batch.set(bathroomRef, {
      'name': 'Bathroom',
      'icon': 'bathtub',
      'color': 0xFF4FD1C5,
      'temperature': 23.0,
      'humidity': 70,
      'order': 3,
    });

    final bathroomDevices = [
      {
        'id': 'bt_light_1',
        'name': 'Bathroom Light',
        'type': 'light',
        'icon': 'lightbulb_outline',
        'isOn': false,
        'value': 0.7,
        'activeColor': 0xFFFFD93D,
      },
      {
        'id': 'bt_fan_1',
        'name': 'Exhaust Fan',
        'type': 'fan',
        'icon': 'toys',
        'isOn': false,
        'value': 0.5,
        'activeColor': 0xFF63B3ED,
      },
    ];

    for (var device in bathroomDevices) {
      final deviceRef = bathroomRef.collection('devices').doc(device['id'] as String);
      batch.set(deviceRef, device);
    }

    // Garage
    final garageRef = _firestore
        .collection('users')
        .doc(userId)
        .collection('rooms')
        .doc('garage');
    
    batch.set(garageRef, {
      'name': 'Garage',
      'icon': 'garage',
      'color': 0xFF718096,
      'temperature': 28.0,
      'humidity': 40,
      'order': 4,
    });

    final garageDevices = [
      {
        'id': 'gr_light_1',
        'name': 'Garage Light',
        'type': 'light',
        'icon': 'lightbulb_outline',
        'isOn': false,
        'value': 1.0,
        'activeColor': 0xFFFFD93D,
      },
      {
        'id': 'gr_lock_1',
        'name': 'Smart Lock',
        'type': 'lock',
        'icon': 'lock',
        'isOn': true,
        'value': 0,
        'activeColor': 0xFF48BB78,
      },
      {
        'id': 'gr_camera_1',
        'name': 'Garage Camera',
        'type': 'camera',
        'icon': 'videocam',
        'isOn': true,
        'value': 0,
        'activeColor': 0xFFF56565,
      },
    ];

    for (var device in garageDevices) {
      final deviceRef = garageRef.collection('devices').doc(device['id'] as String);
      batch.set(deviceRef, device);
    }

    await batch.commit();
  }

  // Get all rooms with devices
  Future<List<Room>> getAllRoomsWithDevices() async {
    if (currentUser == null) return [];

    final roomsSnapshot = await _firestore
        .collection('users')
        .doc(currentUser!.uid)
        .collection('rooms')
        .orderBy('order')
        .get();

    final List<Room> rooms = [];

    for (var roomDoc in roomsSnapshot.docs) {
      final roomData = roomDoc.data();
      
      // Get devices for this room
      final devicesSnapshot = await _firestore
          .collection('users')
          .doc(currentUser!.uid)
          .collection('rooms')
          .doc(roomDoc.id)
          .collection('devices')
          .get();

      final List<SmartDevice> devices = devicesSnapshot.docs.map((deviceDoc) {
        final data = deviceDoc.data();
        return SmartDevice(
          id: deviceDoc.id,
          name: data['name'] ?? '',
          type: _getDeviceType(data['type'] ?? 'light'),
          room: roomData['name'] ?? '',
          icon: _getIconData(data['icon'] ?? 'lightbulb_outline'),
          isOn: data['isOn'] ?? false,
          value: (data['value'] ?? 0).toDouble(),
          activeColor: Color(data['activeColor'] ?? 0xFF6C63FF),
        );
      }).toList();

      rooms.add(Room(
        id: roomDoc.id,
        name: roomData['name'] ?? '',
        icon: _getIconData(roomData['icon'] ?? 'meeting_room'),
        color: Color(roomData['color'] ?? 0xFF6C63FF),
        devices: devices,
        temperature: (roomData['temperature'] ?? 24.0).toDouble(),
        humidity: (roomData['humidity'] ?? 50.0).toDouble(),
      ));
    }

    return rooms;
  }

  DeviceType _getDeviceType(String type) {
    switch (type) {
      case 'light':
        return DeviceType.light;
      case 'ac':
        return DeviceType.ac;
      case 'tv':
        return DeviceType.tv;
      case 'fan':
        return DeviceType.fan;
      case 'speaker':
        return DeviceType.speaker;
      case 'thermostat':
        return DeviceType.thermostat;
      case 'curtain':
        return DeviceType.curtain;
      case 'lock':
        return DeviceType.lock;
      case 'camera':
        return DeviceType.camera;
      default:
        return DeviceType.light;
    }
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'lightbulb_outline':
        return Icons.lightbulb_outline;
      case 'ac_unit':
        return Icons.ac_unit;
      case 'tv':
        return Icons.tv;
      case 'speaker':
        return Icons.speaker;
      case 'toys':
        return Icons.toys;
      case 'blinds':
        return Icons.blinds;
      case 'lock':
        return Icons.lock;
      case 'videocam':
        return Icons.videocam;
      case 'weekend':
        return Icons.weekend;
      case 'bed':
        return Icons.bed;
      case 'kitchen':
        return Icons.kitchen;
      case 'bathtub':
        return Icons.bathtub;
      case 'garage':
        return Icons.garage;
      case 'meeting_room':
        return Icons.meeting_room;
      default:
        return Icons.device_unknown;
    }
  }

  String _getIconName(IconData icon) {
    if (icon == Icons.lightbulb_outline) return 'lightbulb_outline';
    if (icon == Icons.ac_unit) return 'ac_unit';
    if (icon == Icons.tv) return 'tv';
    if (icon == Icons.speaker) return 'speaker';
    if (icon == Icons.toys) return 'toys';
    if (icon == Icons.blinds) return 'blinds';
    if (icon == Icons.lock) return 'lock';
    if (icon == Icons.videocam) return 'videocam';
    if (icon == Icons.weekend) return 'weekend';
    if (icon == Icons.bed) return 'bed';
    if (icon == Icons.kitchen) return 'kitchen';
    if (icon == Icons.bathtub) return 'bathtub';
    if (icon == Icons.garage) return 'garage';
    return 'device_unknown';
  }

  String _getDeviceTypeName(DeviceType type) {
    switch (type) {
      case DeviceType.light:
        return 'light';
      case DeviceType.ac:
        return 'ac';
      case DeviceType.tv:
        return 'tv';
      case DeviceType.fan:
        return 'fan';
      case DeviceType.speaker:
        return 'speaker';
      case DeviceType.thermostat:
        return 'thermostat';
      case DeviceType.curtain:
        return 'curtain';
      case DeviceType.lock:
        return 'lock';
      case DeviceType.camera:
        return 'camera';
    }
  }
}
