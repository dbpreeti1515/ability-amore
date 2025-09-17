import 'package:ability_amore/app/utils/customeText/myText.dart';
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:video_player/video_player.dart' show VideoPlayer, VideoPlayerController;

import '../controllers/video_player_controller.dart';
import '../model/video_model.dart';

class VideoPlayerView extends GetView<VideoPlayerControllerX> {
   VideoPlayerView({super.key});
   final List<VideoItem> videos = [
     VideoItem(
       title: "01 - Online Safety",
       url: "https://firebasestorage.googleapis.com/v0/b/abilityamore-c9ad6.appspot.com/o/Videos%2F01%20-%20Online%20Safety.mp4?alt=media&token=7207603e-936a-4f1d-ae14-8fba8c798e38",
       thumbnail: "https://firebasestorage.googleapis.com/v0/b/abilityamore-c9ad6.appspot.com/o/thumbnail%2Fability_1.png?alt=media&token=be2108fe-b878-42a6-af38-e240b0ca39b1", // example placeholder
     ),
     VideoItem(
       title: "02 - Consent",
       url: "https://firebasestorage.googleapis.com/v0/b/abilityamore-c9ad6.appspot.com/o/Videos%2F02-%20Consent.mp4?alt=media&token=9b7fedaf-03f8-4b6e-9862-5458250025e2",
       thumbnail: "https://firebasestorage.googleapis.com/v0/b/abilityamore-c9ad6.appspot.com/o/thumbnail%2Fability_1.png?alt=media&token=be2108fe-b878-42a6-af38-e240b0ca39b1", // replace if you have real thumbnails
     ),
     VideoItem(
       title: "03 - Safe Sex",
       url: "https://firebasestorage.googleapis.com/v0/b/abilityamore-c9ad6.appspot.com/o/Videos%2F03%20-%20Safe%20Sex.mp4?alt=media&token=08f31a50-0778-4d41-abb8-15bf3745ee1b",
       thumbnail: "https://firebasestorage.googleapis.com/v0/b/abilityamore-c9ad6.appspot.com/o/thumbnail%2Fability_1.png?alt=media&token=be2108fe-b878-42a6-af38-e240b0ca39b1",
     ),
   ];

   @override
   Widget build(BuildContext context) {
     var width = MediaQuery.of(context).size.width;
     var height = MediaQuery.of(context).size.height;
     return Scaffold(
       appBar: AppBar(title: Text("Video List")),
       body: ListView.builder(
         itemCount: videos.length,
         itemBuilder: (context, index) {
           final video = videos[index];
           return Card(

             margin: EdgeInsets.symmetric(vertical: height*0.01, horizontal: width*0.02),
             child: ListTile(
               leading: Image.network(
                 video.thumbnail,
                 width: width*0.23,
                 fit: BoxFit.cover,
               ),
               title: MySubHeadingText(text: video.title,color: Colors.black,textAlign: TextAlign.left,),
               onTap: () {
                 Get.to(() => VideoPlayerPage(video: video));
               },
             ),
           );
         },
       ),
     );
   }
}

class VideoPlayerPage extends StatefulWidget {
  final VideoItem video;

  const VideoPlayerPage({Key? key, required this.video}) : super(key: key);

  @override
  State<VideoPlayerPage> createState() => _VideoPlayerPageState();
}

class _VideoPlayerPageState extends State<VideoPlayerPage> {
  late VideoPlayerController _videoController;
  ChewieController? _chewieController;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _videoController = VideoPlayerController.networkUrl(Uri.parse(widget.video.url));
    _videoController.initialize().then((_) {
      _chewieController = ChewieController(
        videoPlayerController: _videoController,
        autoPlay: true,
        looping: false,
      );
      setState(() => isLoading = false);
    });
  }

  @override
  void dispose() {
    _videoController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.video.title)),
      body: Center(
        child: isLoading
            ? CircularProgressIndicator()
            : AspectRatio(
          aspectRatio: _videoController.value.aspectRatio,
          child: Chewie(controller: _chewieController!),
        ),
      ),
    );
  }
}