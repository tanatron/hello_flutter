import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> contactData = [
      {'name': 'สมชาย ใจดี', 'phone': '081-123-4567', 'icon': Icons.person},
      {'name': 'สมหญิง รักงาน', 'phone': '082-987-6543', 'icon': Icons.build},
      {'name': 'วิชัย มีสุข', 'phone': '083-555-1111', 'icon': Icons.movie},
      // ... รายชื่อผู้ติดต่อเพิ่มเติม
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('ปฏิบัติการบทที่ 5 - Layouts'),
        backgroundColor: Colors.indigo,
      ),
      body: ListView.builder(
        itemCount: contactData.length,
        itemBuilder: (context, index) {
          final contact = contactData[index];
          return ListTile(
            leading: Icon(contact['icon'] as IconData, color: Colors.blue),
            title: Text(contact['name'] as String),
            subtitle: Text(contact['phone'] as String),
            trailing: IconButton(
              icon: const Icon(Icons.message),
              onPressed: () {
                print('ส่งข้อความถึง ${contact['name']}...');
              },
            ),
            onTap: () {
              print('แตะที่ ${contact['name']}');
            },
          );
        },
      ),
    );
  }
}
