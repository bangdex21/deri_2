import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.lightBlueAccent,
          title: const Text('Deri hoerun nasssar'),
        ),
        body: Card(
          margin: const EdgeInsets.all(16.0),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Text('Hello deri!'),
                ),
              ),
              SliverList(
                delegate: SliverChildListDelegate([
                  const ListTile(
                    leading: Icon(Icons.person),
                    title: Text('Mahasiswa 1'),
                    subtitle: Text('Flutter Developer'),
                  ),
                  const ListTile(
                    leading: Icon(Icons.person),
                    title: Text('Mahasiswa 2'),
                    subtitle: Text('UI Designer'),
                  ),
                ]),
              ),
              SliverToBoxAdapter(
                child: Card(
                  elevation: 4,
                  margin: const EdgeInsets.all(8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const ListTile(
                    leading: Icon(
                      Icons.account_circle,
                      size: 40,
                      color: Colors.teal,
                    ),
                    title: Text('Deri hoerun nassar'),
                    subtitle: Text('Pemrograman Mobile'),
                    trailing: Icon(Icons.arrow_forward_ios),
                  ),
                ),
              ),
              SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8.0,
                  mainAxisSpacing: 8.0,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) => Container(
                    decoration: BoxDecoration(
                      color: Colors.teal[100 + (index * 100)],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        'Item ${index + 1}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  childCount: 4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
