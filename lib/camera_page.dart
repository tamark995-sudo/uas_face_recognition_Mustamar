import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'main.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {

  late CameraController _controller;
  late Future<void> _initializeControllerFuture;

  @override
  void initState() {
    super.initState();

    _controller = CameraController(
      cameras[0],
      ResolutionPreset.high,
    );

    _initializeControllerFuture = _controller.initialize();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,

      body: FutureBuilder(
        future: _initializeControllerFuture,

        builder: (context, snapshot) {

          // KAMERA SUDAH READY
          if (snapshot.connectionState == ConnectionState.done) {

            return Stack(
              children: [

                // CAMERA
                SizedBox.expand(
                  child: CameraPreview(_controller),
                ),

                // OVERLAY GELAP
                Container(
                  color: Colors.black.withOpacity(0.2),
                ),

                // TEXT ATAS
                Positioned(
                  top: 60,
                  left: 20,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),

                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: const Text(
                      "AI Face Detection",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                // FRAME WAJAH
                Center(
                  child: Container(
                    width: 260,
                    height: 340,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),

                      border: Border.all(
                        color: Colors.greenAccent,
                        width: 4,
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.greenAccent.withOpacity(0.4),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                  ),
                ),

                // TEXT BAWAH
                const Positioned(
                  bottom: 120,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Text(
                      "Posisikan wajah di dalam frame",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ],
            );
          }

          // LOADING
          return const Center(
            child: CircularProgressIndicator(
              color: Colors.greenAccent,
            ),
          );
        },
      ),
    );
  }
}