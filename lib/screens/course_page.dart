import 'package:flutter/material.dart';

class CoursePage extends StatelessWidget {
  const CoursePage({super.key});

  final List<Map<String, String>> courses = const [
    {'title': 'Flutter Dev', 'price': '\$200'},
    {'title': 'Flutter Dev', 'price': '\$180'},
    {'title': 'Flutter Dev', 'price': '\$150'},
    {'title': 'Flutter Dev', 'price': '\$200'},
    {'title': 'Flutter Dev', 'price': '\$180'},
    {'title': 'Flutter Dev', 'price': '\$150'},
    {'title': 'Flutter Dev', 'price': '\$200'},
    {'title': 'Flutter Dev', 'price': '\$180'},
    {'title': 'Flutter Dev', 'price': '\$150'},
  ];

  final String sampleImage =
      'https://flutter.dev/images/flutter-logo-sharing.png';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Course Page'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: courses.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, // 3 columns
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.65, // controls height of boxes
          ),
          itemBuilder: (context, index) {
            final course = courses[index];
            return Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              child: Padding(
                padding: const EdgeInsets.all(6.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      height: 60,
                      child: Image.network(
                        sampleImage,
                        fit: BoxFit.contain,
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          course['title']!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          course['price']!,
                          style: const TextStyle(
                              color: Colors.green, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                  'Applied for ${course['title']} successfully!'),
                            ),
                          );
                        },
                        child: const Text('Apply'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          textStyle: const TextStyle(fontSize: 12),
                          backgroundColor: Colors.blueAccent,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
