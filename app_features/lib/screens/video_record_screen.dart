import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

class VideoRecordScreen extends StatefulWidget {
  @override
  State<VideoRecordScreen> createState() => _VideoRecordScreenState();
}

class _VideoRecordScreenState extends State<VideoRecordScreen> {
  CameraController? controller;

  @override
  void initState() {
    super.initState();
    initCamera();
  }

  Future initCamera() async {
    final cameras = await availableCameras();
    controller = CameraController(cameras[0], ResolutionPreset.medium);
    await controller!.initialize();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (controller == null || !controller!.value.isInitialized) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(title: Text("Video Recording")),
      body: Column(
        children: [
          AspectRatio(
            aspectRatio: controller!.value.aspectRatio,
            child: CameraPreview(controller!),
          ),
          ElevatedButton(
            onPressed: () async {
              await controller!.startVideoRecording();
            },
            child: Text("Start Recording"),
          ),
          ElevatedButton(
            onPressed: () async {
              await controller!.stopVideoRecording();
            },
            child: Text("Stop Recording"),
          ),
        ],
      ),
    );
  }
}
