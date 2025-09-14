import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionHandler {
  static Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.request();
    return status.isGranted;
  }

  static Future<bool> requestStoragePermission() async {
    final status = await Permission.storage.request();
    return status.isGranted;
  }

  static Future<bool> checkCameraPermission() async {
    final status = await Permission.camera.status;
    return status.isGranted;
  }

  static Future<bool> checkStoragePermission() async {
    final status = await Permission.storage.status;
    return status.isGranted;
  }

  static Future<void> openAppSettings() async {
    await openAppSettings();
  }

  static Future<bool> requestAllPermissions() async {
    final cameraStatus = await Permission.camera.request();
    final storageStatus = await Permission.storage.request();

    return cameraStatus.isGranted && storageStatus.isGranted;
  }

  static Future<Map<Permission, PermissionStatus>> requestPermissions(
      List<Permission> permissions,
      ) async {
    return await permissions.request();
  }
}

class PermissionRequestDialog extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback onGranted;
  final VoidCallback onDenied;

  const PermissionRequestDialog({
    super.key,
    required this.title,
    required this.message,
    required this.onGranted,
    required this.onDenied,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: onDenied,
          child: const Text('Deny'),
        ),
        TextButton(
          onPressed: onGranted,
          child: const Text('Allow'),
        ),
      ],
    );
  }
}