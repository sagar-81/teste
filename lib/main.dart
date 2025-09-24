import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OverlayPermission {
  static const platform = MethodChannel("overlay_channel");

  static Future<bool> requestPermission() async {
    try {
      final result = await platform.invokeMethod("requestOverlayPermission");
      return result == true;
    } catch (e) {
      return false;
    }
  }
}

void main() {
  runApp(Data());
}

class Data extends StatelessWidget {
  const Data({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            ElevatedButton(
              onPressed: () async {
                log("===== Tapped");
                bool granted = await OverlayPermission.requestPermission();
                log("===== $granted");
                if (granted) {
                  await OverlayPermission.platform.invokeMethod("startOverlay");
                }
              },
              child: Text("Show Overlay"),
            ),
          ],
        ),
      ),
    );
  }
}
