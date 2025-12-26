import 'dart:io';
import 'dart:ui' as ui;
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await generateAppIcon();
  exit(0);
}

Future<void> generateAppIcon() async {
  final pictureRecorder = ui.PictureRecorder();
  final canvas = Canvas(pictureRecorder);
  final size = Size(1024, 1024);
  
  // Draw blue background
  final paint = Paint()
    ..color = const Color(0xFF2196F3)  // Material Blue 500
    ..style = PaintingStyle.fill;
  
  canvas.drawCircle(
    Offset(size.width / 2, size.height / 2),
    size.width / 2,
    paint,
  );
  
  // Add text
  final textPainter = TextPainter(
    text: TextSpan(
      text: 'CL',
      style: TextStyle(
        fontSize: 400,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    ),
    textDirection: TextDirection.ltr,
  );
  
  textPainter.layout();
  textPainter.paint(
    canvas,
    Offset(
      (size.width - textPainter.width) / 2,
      (size.height - textPainter.height) / 2,
    ),
  );
  
  // Convert to image
  final img = await pictureRecorder.endRecording().toImage(
    size.width.toInt(),
    size.height.toInt(),
  );
  
  // Convert to byte data
  final byteData = await img.toByteData(format: ui.ImageByteFormat.png);
  final buffer = byteData!.buffer.asUint8List();
  
  // Save to file
  final directory = await getApplicationDocumentsDirectory();
  final file = File('${directory.path}/icon.png');
  await file.writeAsBytes(buffer);
  
  print('Icon generated at: ${file.path}');
  
  // Copy to assets/icon directory
  final assetsDir = Directory('${directory.parent.parent.path}/assets/icon');
  if (!await assetsDir.exists()) {
    await assetsDir.create(recursive: true);
  }
  
  final assetFile = File('${assetsDir.path}/icon.png');
  await assetFile.writeAsBytes(buffer);
  print('Icon copied to: ${assetFile.path}');
}
