import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const DemoPage(),
    );
  }
}

class DemoPage extends StatelessWidget {
  const DemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Flutter Layout Demo")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Основний Layout
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              color: Colors.blue.shade50,
              child: Column(
                children: [
                  const Text(
                    "Основний Layout",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),

                  // Верхній ряд: Button | Image | Image
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text("Button"),
                      ),
                      const SizedBox(width: 20),
                      Image.network(
                        "https://www.pngall.com/wp-content/uploads/8/Sample-PNG-Image.png",
                        width: 80,
                        height: 80,
                      ),
                      const SizedBox(width: 20),
                      Column(
                        children: [
                          Image.network(
                            "https://www.pngall.com/wp-content/uploads/8/Sample-PNG-Image.png",
                            width: 80,
                            height: 80,
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: () {},
                            child: const Text("Button"),
                          ),
                          const SizedBox(height: 10),
                          Image.network(
                            "https://www.pngall.com/wp-content/uploads/8/Sample-PNG-Image.png",
                            width: 80,
                            height: 80,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ListViews
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text(
                    "ListView зі скролом",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Image + Button
                      Column(
                        children: [
                          Image.network(
                            "https://www.pngall.com/wp-content/uploads/8/Sample-PNG-Image.png",
                            width: 100,
                            height: 100,
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: () {},
                            child: const Text("Button"),
                          ),
                        ],
                      ),
                      const SizedBox(width: 10),

                      // Права колонка: ListView
                      Expanded(
                        child: SizedBox(
                          height: 150,
                          child: ListView.builder(
                            itemCount: 6,
                            itemBuilder: (context, index) {
                              return ListTile(
                                leading: const Icon(Icons.star),
                                title: Text("Елемент №${index + 1}"),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Складний Layout
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              color: Colors.purple.shade50,
              child: Column(
                children: [
                  const Text(
                    "Складний Layout",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Column(
                          children: [
                            Container(
                              height: 100,
                              color: Colors.red.shade100,
                              child: const Center(child: Text("Column 1")),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              height: 100,
                              color: Colors.red.shade200,
                              child: const Center(child: Text("Column 2")),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        flex: 3,
                        child: Stack(
                          children: [
                            Container(
                              height: 210,
                              color: Colors.blue.shade100,
                            ),
                            Positioned(
                              top: 20,
                              left: 20,
                              child: Container(
                                width: 120,
                                height: 120,
                                color: Colors.blue.shade300,
                                child: const Center(child: Text("Stack Box")),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    height: 150,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        Container(
                          width: 120,
                          color: Colors.orange.shade100,
                          child: const Center(child: Text("Item 1")),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          width: 120,
                          color: Colors.orange.shade200,
                          child: const Center(child: Text("Item 2")),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          width: 120,
                          color: Colors.orange.shade300,
                          child: const Center(child: Text("Item 3")),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}