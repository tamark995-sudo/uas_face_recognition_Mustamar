import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'main.dart';

class DatasetPage extends StatefulWidget {

  DatasetPage({super.key});

  @override
  State<DatasetPage> createState() => _DatasetPageState();
}

class _DatasetPageState extends State<DatasetPage> {

  late CameraController _controller;
  late Future<void> _initializeControllerFuture;

  final TextEditingController nameController =
      TextEditingController();

  List<String> datasetNames = [];

  @override
  void initState() {
    super.initState();

    _controller = CameraController(
      cameras[0],
      ResolutionPreset.high,
    );

    _initializeControllerFuture =
        _controller.initialize();
  }

  @override
  void dispose() {
    _controller.dispose();
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFF0F2027),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,

        title: const Text(
          "Dataset Wajah",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: FutureBuilder(
        future: _initializeControllerFuture,

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.done) {

            return Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                children: [

                  // INPUT
                  TextField(
                    controller: nameController,

                    style: const TextStyle(
                      color: Colors.white,
                    ),

                    decoration: InputDecoration(
                      hintText: "Masukkan Nama",

                      hintStyle: const TextStyle(
                        color: Colors.white54,
                      ),

                      filled: true,
                      fillColor: Colors.white10,

                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(20),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // CAMERA PREVIEW
                  Container(
                    width: 260,
                    height: 340,

                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(25),

                      border: Border.all(
                        color: Colors.greenAccent,
                        width: 4,
                      ),
                    ),

                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(20),

                      child: CameraPreview(_controller),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // BUTTON AMBIL WAJAH
                  SizedBox(
                    width: double.infinity,
                    height: 60,

                    child: ElevatedButton.icon(
                      onPressed: () async {

                        if (nameController
                            .text
                            .isEmpty) {

                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Masukkan nama terlebih dahulu",
                              ),
                            ),
                          );

                          return;
                        }

                        // AMBIL FOTO
                        await _initializeControllerFuture;

                        await _controller.takePicture();

                        setState(() {

                          datasetNames.add(
                            nameController.text,
                          );
                        });

                        nameController.clear();

                        ScaffoldMessenger.of(context)
                            .showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Wajah berhasil disimpan",
                            ),
                          ),
                        );
                      },

                      icon: const Icon(
                        Icons.camera_alt,
                        color: Colors.black,
                      ),

                      label: const Text(
                        "Ambil Wajah",

                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            Colors.greenAccent,

                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(20),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // LIST DATASET
                  Expanded(
                    child: ListView.builder(
                      itemCount: datasetNames.length,

                      itemBuilder:
                          (context, index) {

                        return Card(
                          color: Colors.white10,

                          child: ListTile(
                            leading: const Icon(
                              Icons.face,
                              color:
                                  Colors.greenAccent,
                            ),

                            title: Text(
                              datasetNames[index],

                              style: const TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          }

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