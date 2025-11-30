import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:pattern_program/pages/global_variable.dart';
import 'package:video_player/video_player.dart';

class VideoListScreen extends StatefulWidget {
  @override
  _VideoListScreenState createState() => _VideoListScreenState();
}

class _VideoListScreenState extends State<VideoListScreen> {
  List<dynamic> videos = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchVideos();
  }

  Future<void> fetchVideos() async {
    final response = await http.get(Uri.parse(GlobalVariable.FETCH_URL)); // ✅ Update with your server IP

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      print(data);
      if (data["success"]) {
        setState(() {
          videos = data["videos"];
          isLoading = false;
        });
      }
    } else {
      print("Failed to fetch videos");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Video List")),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : videos.isEmpty
          ? Center(child: Text("No videos found"))
          : ListView.builder(
        itemCount: videos.length,
        itemBuilder: (context, index) {
          return VideoTile(videoUrl: videos[index]["video_url"],);
        },
      ),
    );
  }
}

class VideoTile extends StatefulWidget {
  final String videoUrl;
  VideoTile({required this.videoUrl});

  @override
  _VideoTileState createState() => _VideoTileState();
}

class _VideoTileState extends State<VideoTile> {
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.network(widget.videoUrl)
      ..initialize().then((_) {
        setState(() {});
      });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          _controller.value.isInitialized
              ? AspectRatio(
            aspectRatio: _controller.value.aspectRatio,
            child: VideoPlayer(_controller),
          )
              : Container(height: 200, child: Center(child: CircularProgressIndicator())),
          IconButton(
            icon: Icon(_controller.value.isPlaying ? Icons.pause : Icons.play_arrow),
            onPressed: () {
              setState(() {
                _controller.value.isPlaying ? _controller.pause() : _controller.play();
              });
            },
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
