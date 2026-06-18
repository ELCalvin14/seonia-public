import 'package:flutter/material.dart';

class AppNotification {
  final String id;
  final String title;
  final String body;
  final DateTime time;
  bool read;
  final IconData icon;

  AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    this.read = false,
    this.icon = Icons.info_outline,
  });
}
