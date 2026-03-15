import 'package:flutter/material.dart';
import 'package:record/record.dart';

class AudioVideoScreen extends StatefulWidget {
  const AudioVideoScreen({super.key});

  @override
  State<AudioVideoScreen> createState() => _AudioVideoScreenState();
}

class _AudioVideoScreenState extends State<AudioVideoScreen> {
  final AudioRecorder recorder = AudioRecorder();
  bool isRecording = false;

  Future startRecording() async {
    if (await recorder.hasPermission()) {
      await recorder.start(
        const RecordConfig(),
        path: 'audio.m4a',
      );

      setState(() {
        isRecording = true;
      });
    }
  }

  Future stopRecording() async {
    final path = await recorder.stop();

    setState(() {
      isRecording = false;
    });

    print("Audio saved at: $path");
  }

  @override
  void dispose() {
    recorder.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Audio Recording")),
      body: Center(
        child: ElevatedButton(
          onPressed: isRecording ? stopRecording : startRecording,
          child: Text(isRecording ? "Stop Recording" : "Start Recording"),
        ),
      ),
    );
  }
}
