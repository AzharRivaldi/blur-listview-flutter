import 'package:flutter/material.dart';

import '../model/model_home.dart';
import '../service/api_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isBlurAll = true;
  late Future<List<ModelHome>> futureVideos;

  @override
  void initState() {
    super.initState();
    futureVideos = VideoService().fetchVideos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text("Blured ListView",
            style: TextStyle(
              color: Colors.black,
            )
        ),
        actions: [
          IconButton(
            icon: Icon(
              isBlurAll ? Icons.visibility_off : Icons.visibility,
              color: Colors.black,
            ),
            onPressed: () {
              setState(() {
                isBlurAll = !isBlurAll;
              });
            },
          ),
        ],
      ),
      body: FutureBuilder<List<ModelHome>>(
        future: futureVideos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Error: ${snapshot.error}",
                style: const TextStyle(color: Colors.white),
              ),
            );
          }

          final items = snapshot.data!;

          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];

              return Card(
                shape: RoundedRectangleBorder(
                    borderRadius: .circular(20)
                ),
                elevation: 5,
                shadowColor: Colors.black26,
                margin: .all(10),
                child: Padding(
                  padding: .all(12),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Stack(
                        alignment: .center,
                        children: [
                          ClipRRect(
                            borderRadius: .circular(16),
                            child: Image.network(
                              item.url,
                              height: 200,
                              width: .infinity,
                              fit: .cover,
                            ),
                          ),

                          if (isBlurAll)
                            ClipRRect(
                              borderRadius: .circular(16),
                              child: BackdropFilter(
                                filter: .blur(
                                  sigmaX: 12,
                                  sigmaY: 12,
                                ),
                                child: Container(
                                  height: 200,
                                  color: Colors.black.withValues(alpha: 0.3),
                                ),
                              ),
                            ),

                          Icon(
                            Icons.play_circle_fill,
                            size: 60,
                            color: Colors.white.withValues(alpha: 0.9),
                          ),

                          Positioned(
                            bottom: 8,
                            right: 8,
                            child: Container(
                              padding: .symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.7),
                                borderRadius: .circular(8),
                              ),
                              child: Text(
                                item.duration,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        item.title,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
