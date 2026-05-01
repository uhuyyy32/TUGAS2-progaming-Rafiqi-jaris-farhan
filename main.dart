import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CrudPage(),
    );
  }
}

class CrudPage extends StatefulWidget {
  @override
  _CrudPageState createState() => _CrudPageState();
}

class _CrudPageState extends State<CrudPage> {
  List<Map<String, String>> data = [];

  final titleController = TextEditingController();
  final contentController = TextEditingController();

  int? editIndex;

  void showForm({int? index}) {
    if (index != null) {
      titleController.text = data[index]['title']!;
      contentController.text = data[index]['content']!;
      editIndex = index;
    } else {
      titleController.clear();
      contentController.clear();
      editIndex = null;
    }

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(index == null ? "Tambah Data" : "Edit Data"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: contentController,
              decoration: InputDecoration(labelText: 'Content'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (editIndex == null) {
                // CREATE
                setState(() {
                  data.add({
                    'title': titleController.text,
                    'content': contentController.text,
                  });
                });
              } else {
                // UPDATE
                setState(() {
                  data[editIndex!] = {
                    'title': titleController.text,
                    'content': contentController.text,
                  };
                });
              }

              Navigator.pop(context);
            },
            child: Text("Simpan"),
          )
        ],
      ),
    );
  }

  void deleteData(int index) {
    setState(() {
      data.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("CRUD UI Sederhana"),
      ),
      body: data.isEmpty
          ? Center(child: Text("Belum ada data"))
          : ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text(data[index]['title']!),
              subtitle: Text(data[index]['content']!),
              onTap: () => showForm(index: index),
              trailing: IconButton(
                icon: Icon(Icons.delete, color: Colors.red),
                onPressed: () => deleteData(index),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showForm(),
        child: Icon(Icons.add),
      ),
    );
  }
}