class Apod {
  final String copyright;
  final String date;
  final String explanation;
  final String url;
  final String? hdUrl;
  final String mediaType;
  final String title;

  Apod({
    required this.copyright,
    required this.date,
    required this.explanation,
    required this.url,
    this.hdUrl,
    required this.mediaType,
    required this.title,
  });
}
