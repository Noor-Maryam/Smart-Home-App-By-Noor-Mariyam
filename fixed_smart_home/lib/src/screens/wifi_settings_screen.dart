import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../theme/app_colors.dart';

class WiFiSettingsScreen extends StatefulWidget {
  const WiFiSettingsScreen({super.key});

  @override
  State<WiFiSettingsScreen> createState() => _WiFiSettingsScreenState();
}

class _WiFiSettingsScreenState extends State<WiFiSettingsScreen> {
  bool _isLoading = true;
  String _connectionStatus = 'Checking...';
  String _wifiName = 'Unknown';
  List<Map<String, dynamic>> _connectedDevices = [];
  bool _isWifiEnabled = false;

  @override
  void initState() {
    super.initState();
    _checkConnectivity();
    _loadConnectedDevices();
  }

  Future<void> _checkConnectivity() async {
    try {
      final connectivityResult = await Connectivity().checkConnectivity();
      
      setState(() {
        if (connectivityResult == ConnectivityResult.wifi) {
          _connectionStatus = 'Connected to Wi-Fi';
          _isWifiEnabled = true;
          _wifiName = 'Home Network';
        } else if (connectivityResult == ConnectivityResult.mobile) {
          _connectionStatus = 'Connected to Mobile Data';
          _isWifiEnabled = false;
          _wifiName = 'Not connected';
        } else if (connectivityResult == ConnectivityResult.ethernet) {
          _connectionStatus = 'Connected to Ethernet';
          _isWifiEnabled = false;
          _wifiName = 'Ethernet';
        } else {
          _connectionStatus = 'No Internet Connection';
          _isWifiEnabled = false;
          _wifiName = 'Not connected';
        }
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _connectionStatus = 'Error checking connectivity';
        _isLoading = false;
      });
    }
  }

  void _loadConnectedDevices() {
    // Simulated connected devices
    _connectedDevices = [
      {
        'name': 'Living Room Light',
        'type': 'Smart Light',
        'icon': Icons.lightbulb_outline,
        'status': 'Online',
        'ip': '192.168.1.101',
      },
      {
        'name': 'Air Conditioner',
        'type': 'AC Unit',
        'icon': Icons.ac_unit,
        'status': 'Online',
        'ip': '192.168.1.102',
      },
      {
        'name': 'Smart TV',
        'type': 'Television',
        'icon': Icons.tv,
        'status': 'Online',
        'ip': '192.168.1.103',
      },
      {
        'name': 'Security Camera',
        'type': 'Camera',
        'icon': Icons.videocam,
        'status': 'Online',
        'ip': '192.168.1.104',
      },
      {
        'name': 'Smart Speaker',
        'type': 'Speaker',
        'icon': Icons.speaker,
        'status': 'Offline',
        'ip': '192.168.1.105',
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios,
            color: isDark ? AppColors.textWhite : AppColors.textPrimary,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Wi-Fi Settings',
          style: TextStyle(
            color: isDark ? AppColors.textWhite : AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Connection Status Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: _isWifiEnabled
                          ? AppColors.primaryGradient
                          : LinearGradient(
                              colors: [Colors.grey.shade400, Colors.grey.shade500],
                            ),
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: (_isWifiEnabled ? AppColors.primary : Colors.grey)
                              .withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(
                            _isWifiEnabled ? Icons.wifi : Icons.wifi_off,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _wifiName,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _connectionStatus,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.8),
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: _checkConnectivity,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Refresh'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppColors.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Network Info
                  Text(
                    'Network Information',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: isDark ? AppColors.textWhite : AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkCard : AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildNetworkInfoRow(
                          'Network Name',
                          _wifiName,
                          Icons.wifi,
                          isDark,
                        ),
                        const Divider(height: 24),
                        _buildNetworkInfoRow(
                          'Signal Strength',
                          _isWifiEnabled ? 'Strong' : 'N/A',
                          Icons.signal_wifi_4_bar,
                          isDark,
                        ),
                        const Divider(height: 24),
                        _buildNetworkInfoRow(
                          'IP Address',
                          '192.168.1.100',
                          Icons.router,
                          isDark,
                        ),
                        const Divider(height: 24),
                        _buildNetworkInfoRow(
                          'Gateway',
                          '192.168.1.1',
                          Icons.hub,
                          isDark,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Connected Devices
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Connected Devices',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isDark ? AppColors.textWhite : AppColors.textPrimary,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${_connectedDevices.length} devices',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _connectedDevices.length,
                    itemBuilder: (context, index) {
                      final device = _connectedDevices[index];
                      return _buildDeviceCard(device, isDark);
                    },
                  ),
                  const SizedBox(height: 24),
                  // Add Device Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: const Text('Scanning for new devices...'),
                            backgroundColor: AppColors.primary,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Add New Device'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }

  Widget _buildNetworkInfoRow(
    String label,
    String value,
    IconData icon,
    bool isDark,
  ) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: AppColors.primary,
            size: 20,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? AppColors.textLight : AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: isDark ? AppColors.textWhite : AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDeviceCard(Map<String, dynamic> device, bool isDark) {
    final isOnline = device['status'] == 'Online';
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: (isOnline ? AppColors.primary : Colors.grey).withOpacity(0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              device['icon'],
              color: isOnline ? AppColors.primary : Colors.grey,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  device['name'],
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppColors.textWhite : AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  device['ip'],
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? AppColors.textLight : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: (isOnline ? AppColors.success : AppColors.error).withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              device['status'],
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isOnline ? AppColors.success : AppColors.error,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
