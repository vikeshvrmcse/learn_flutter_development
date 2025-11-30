import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
import 'package:pattern_program/pages/global_variable.dart';
import 'package:pattern_program/pages/video_list_screen.dart';

class VideoUploadScreen extends StatefulWidget {
  @override
  _VideoUploadScreenState createState() => _VideoUploadScreenState();
}

class _VideoUploadScreenState extends State<VideoUploadScreen> {
  File? _videoFile;
  bool _isUploading = false;

  // Pick video using File Picker
  Future<void> _pickVideo() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.video,
    );

    if (result != null && result.files.isNotEmpty) {
      setState(() {
        _videoFile = File(result.files.single.path!);
      });
    } else {
      print("No file selected");
    }
  }

  // Upload video to server
// Upload video to server



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Upload Video")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _videoFile != null
                ? Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(border: Border.all()),
              child: Center(child: Text("Selected: ${basename(_videoFile!.path)}")),
            )
                : Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(border: Border.all()),
              child: Center(child: Text("No video selected")),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: Icon(Icons.video_library),
              label: Text("Choose Video"),
              onPressed: _pickVideo,
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: _isUploading ? CircularProgressIndicator(color: Colors.white) : Icon(Icons.cloud_upload),
              label: Text("Upload Video"),
              onPressed: _isUploading ? null : () => _uploadVideo(context), // ✅ Pass context here
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: _isUploading ? CircularProgressIndicator(color: Colors.white) : Icon(Icons.cloud_upload),
              label: Text("Show Video"),
              onPressed:(){ Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => VideoListScreen()),
              );}, // ✅ Pass context here
            ),
          ],
        ),
      ),
    );
  }
  Future<void> _uploadVideo(BuildContext context) async { // ✅ Pass context explicitly
    if (_videoFile == null) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please select a video first")),
      );
      return;
    }

    setState(() {
      _isUploading = true;
    });

    var uri = Uri.parse(GlobalVariable.BASE_URL);
    var request = http.MultipartRequest("POST", uri);

    var videoStream = http.ByteStream(_videoFile!.openRead());
    var videoLength = await _videoFile!.length();
    var multipartFile = http.MultipartFile(
        'video', videoStream, videoLength, filename: basename(_videoFile!.path));

    request.files.add(multipartFile);

    try {
      var response = await request.send();
      var responseBody = await response.stream.bytesToString();

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(responseBody)),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Upload failed: $e")),
      );
    } finally {
      if (!mounted) return;
      setState(() {
        _isUploading = false;
      });
    }
  }

}
