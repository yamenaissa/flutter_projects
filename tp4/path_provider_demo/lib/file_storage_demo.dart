import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class FileStorageDemo extends StatefulWidget {
  @override
  _FileStorageDemoState createState() => _FileStorageDemoState();
}

class _FileStorageDemoState extends State<FileStorageDemo> {
  String documentsPath = '';
  String tempPath = '';
  String fileContent = '';
  TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    getPaths();
    readFile();
  }

  Future getPaths() async {
    final docDir = await getApplicationDocumentsDirectory();
    final tempDir = await getTemporaryDirectory();
    
    setState(() {
      documentsPath = docDir.path;
      tempPath = tempDir.path;
    });
  }

  // Write to file
  Future<void> writeFile(String text) async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/myfile.txt');
    await file.writeAsString(text);
    readFile(); // Read the file after writing
  }

  // Read from file
  Future<void> readFile() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/myfile.txt');
      
      if (await file.exists()) {
        String content = await file.readAsString();
        setState(() {
          fileContent = content;
        });
      } else {
        setState(() {
          fileContent = 'No file found';
        });
      }
    } catch (e) {
      setState(() {
        fileContent = 'Error reading file: $e';
      });
    }
  }

  // Delete file
  Future<void> deleteFile() async {
    try {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/myfile.txt');
      
      if (await file.exists()) {
        await file.delete();
        setState(() {
          fileContent = 'File deleted';
        });
      }
    } catch (e) {
      print('Error deleting file: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('File Storage Demo')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Documents Path:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(documentsPath, style: TextStyle(fontSize: 12)),
            SizedBox(height: 20),
            
            Text(
              'Temp Path:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(tempPath, style: TextStyle(fontSize: 12)),
            SizedBox(height: 30),
            
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Enter text to save',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () {
                    writeFile(_controller.text);
                  },
                  child: Text('Save to File'),
                ),
                ElevatedButton(
                  onPressed: readFile,
                  child: Text('Read File'),
                ),
                ElevatedButton(
                  onPressed: deleteFile,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: Text('Delete File'),
                ),
              ],
            ),
            SizedBox(height: 20),
            
            Text(
              'File Content:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(5),
              ),
              child: Text(fileContent.isEmpty ? 'No content' : fileContent),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}