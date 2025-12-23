import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/device_model.dart';
import '../models/room_model.dart';
import '../models/sample_data.dart';
import '../services/firebase_service.dart';

enum AuthState { initial, authenticated, unauthenticated }

class HomeProvider with ChangeNotifier {
  final FirebaseService _firebaseService = FirebaseService();

  List<Room> _rooms = [];
  int _selectedRoomIndex = 0;
  bool _isDarkMode = false;
  String _userName = 'Guest';
  String _userEmail = '';
  double _homeTemperature = 24.0;
  double _homeHumidity = 50.0;
  final int _energyUsage = 156;
  AuthState _authState = AuthState.initial;
  bool _isLoading = false;
  final bool _useFirebase = true;

  HomeProvider() {
    _initialize();
  }

  Future<void> _initialize() async {
    _isLoading = true;
    notifyListeners();

    await _loadLocalSettings();
    _listenToAuthChanges();
  }

  Future<void> _loadLocalSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _isDarkMode = prefs.getBool('isDarkMode') ?? false;
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading local settings: $e');
    }
  }

  void _listenToAuthChanges() {
    _firebaseService.authStateChanges.listen((User? user) async {
      if (user != null) {
        _authState = AuthState.authenticated;
        _userName = user.displayName ?? 'User';
        _userEmail = user.email ?? '';

        if (_useFirebase) {
          await _loadUserData();
          await _loadRoomsFromFirebase();
        } else {
          _loadLocalData();
        }
      } else {
        _authState = AuthState.unauthenticated;
        _userName = 'Guest';
        _userEmail = '';
        _rooms = [];
      }
      _isLoading = false;
      notifyListeners();
    });
  }

  Future<void> _loadUserData() async {
    try {
      final userData = await _firebaseService.getUserData();
      if (userData != null) {
        _userName = userData['name'] ?? _userName;
        _isDarkMode = userData['isDarkMode'] ?? false;
        _homeTemperature = (userData['homeTemperature'] ?? 24.0).toDouble();
        _homeHumidity = (userData['homeHumidity'] ?? 50.0).toDouble();
      }
    } catch (e) {
      debugPrint('Error loading user data: $e');
    }
  }

  Future<void> _loadRoomsFromFirebase() async {
    try {
      _rooms = await _firebaseService.getAllRoomsWithDevices();
      if (_rooms.isEmpty) {
        _loadLocalData();
      }
      notifyListeners();
    } catch (e) {
      debugPrint('Error loading rooms from Firebase: $e');
      _loadLocalData();
    }
  }

  void _loadLocalData() {
    _rooms = List<Room>.from(SampleData.rooms.map((room) => room.copyWith(
      devices: List<SmartDevice>.from(room.devices.map((d) => d.copyWith())),
    )));
    notifyListeners();
  }

  // Getters
  List<Room> get rooms => _rooms;
  int get selectedRoomIndex => _selectedRoomIndex;

  Room get selectedRoom {
    if (_rooms.isNotEmpty) {
      return _rooms[_selectedRoomIndex.clamp(0, _rooms.length - 1)];
    }
    return Room(
      id: 'empty',
      name: 'No Rooms',
      icon: Icons.meeting_room,
      color: const Color(0xFF6C63FF),
    );
  }

  bool get isDarkMode => _isDarkMode;
  String get userName => _userName;
  String get userEmail => _userEmail;
  double get homeTemperature => _homeTemperature;
  double get homeHumidity => _homeHumidity;
  int get energyUsage => _energyUsage;
  AuthState get authState => _authState;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _authState == AuthState.authenticated;
  User? get currentUser => _firebaseService.currentUser;

  List<SmartDevice> get allDevices {
    final List<SmartDevice> all = [];
    for (var room in _rooms) {
      all.addAll(room.devices);
    }
    return all;
  }

  int get activeDevicesCount => allDevices.where((d) => d.isOn).length;
  int get totalDevicesCount => allDevices.length;

  // Authentication Methods
  Future<void> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      await _firebaseService.signUp(
        email: email,
        password: password,
        name: name,
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      await _firebaseService.signIn(
        email: email,
        password: password,
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    try {
      _isLoading = true;
      notifyListeners();

      await _firebaseService.signOut();
      _rooms = [];
      _selectedRoomIndex = 0;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> resetPassword(String email) async {
    await _firebaseService.resetPassword(email);
  }

  // Settings
  void setSelectedRoom(int index) {
    if (index >= 0 && index < _rooms.length) {
      _selectedRoomIndex = index;
      notifyListeners();
    }
  }

  Future<void> toggleDarkMode() async {
    _isDarkMode = !_isDarkMode;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isDarkMode', _isDarkMode);
    } catch (e) {
      debugPrint('Error saving dark mode: $e');
    }

    if (isAuthenticated && _useFirebase) {
      try {
        await _firebaseService.updateUserSettings(isDarkMode: _isDarkMode);
      } catch (e) {
        debugPrint('Error updating dark mode in Firebase: $e');
      }
    }
  }

  Future<void> toggleDevice(String deviceId) async {
    for (var room in _rooms) {
      final deviceIndex = room.devices.indexWhere((d) => d.id == deviceId);
      if (deviceIndex != -1) {
        final device = room.devices[deviceIndex];
        device.isOn = !device.isOn;
        notifyListeners();

        if (isAuthenticated && _useFirebase) {
          try {
            await _firebaseService.updateDevice(
              roomId: room.id,
              deviceId: deviceId,
              isOn: device.isOn,
            );
          } catch (e) {
            debugPrint('Error updating device in Firebase: $e');
          }
        }
        return;
      }
    }
  }

  Future<void> setDeviceValue(String deviceId, double value) async {
    for (var room in _rooms) {
      final deviceIndex = room.devices.indexWhere((d) => d.id == deviceId);
      if (deviceIndex != -1) {
        final device = room.devices[deviceIndex];
        device.value = value;
        notifyListeners();

        if (isAuthenticated && _useFirebase) {
          try {
            await _firebaseService.updateDevice(
              roomId: room.id,
              deviceId: deviceId,
              value: value,
            );
          } catch (e) {
            debugPrint('Error updating device value in Firebase: $e');
          }
        }
        return;
      }
    }
  }

  Future<void> setHomeTemperature(double temp) async {
    _homeTemperature = temp;
    notifyListeners();

    if (isAuthenticated && _useFirebase) {
      try {
        await _firebaseService.updateUserSettings(homeTemperature: temp);
      } catch (e) {
        debugPrint('Error updating home temperature in Firebase: $e');
      }
    }
  }

  SmartDevice? getDeviceById(String deviceId) {
    for (var room in _rooms) {
      for (var device in room.devices) {
        if (device.id == deviceId) {
          return device;
        }
      }
    }
    return null;
  }

  List<SmartDevice> getDevicesByType(DeviceType type) {
    return allDevices.where((d) => d.type == type).toList();
  }

  List<SmartDevice> getActiveDevices() {
    return allDevices.where((d) => d.isOn).toList();
  }

  String getRoomIdForDevice(String deviceId) {
    for (var room in _rooms) {
      if (room.devices.any((d) => d.id == deviceId)) {
        return room.id;
      }
    }
    return '';
  }

  Future<void> refreshData() async {
    if (isAuthenticated && _useFirebase) {
      _isLoading = true;
      notifyListeners();

      await _loadUserData();
      await _loadRoomsFromFirebase();

      _isLoading = false;
      notifyListeners();
    }
  }
}
