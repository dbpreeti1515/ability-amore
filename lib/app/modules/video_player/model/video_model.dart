class VideoItem {
  final String title;
  final String url;
  final String thumbnail; // optional, for now we can use network image or placeholder

  VideoItem({required this.title, required this.url, required this.thumbnail});
}
