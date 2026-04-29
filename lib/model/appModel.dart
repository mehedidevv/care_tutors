class AppModel {
  final String title;
  final String date;
  final String explanation;
  final String imageUrl;
  final String mediaType;
  final String? copyright;

  const AppModel({
    required this.title,
    required this.date,
    required this.explanation,
    required this.imageUrl,
    required this.mediaType,
    this.copyright,
  });

  factory AppModel.fromJson(Map<String, dynamic> json) {
    return AppModel(
      title: json['title'] ?? '',
      date: json['date'] ?? '',
      explanation: json['explanation'] ?? '',
      imageUrl: json['hdurl'] ?? json['url'] ?? '',
      mediaType: json['media_type'] ?? 'image',
      copyright: json['copyright'],
    );
  }
}