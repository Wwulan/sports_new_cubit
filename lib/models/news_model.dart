/// Data architecture mapping individual sports news articles from the remote API payload.
class NewsModel {
  final String title;
  final String description;
  final String source;

  NewsModel({
    required this.title,
    required this.description,
    required this.source,
  });

  /// Factory constructor to securely parse incoming network JSON arrays.
  factory NewsModel.fromJson(Map<String, dynamic> json) {
    // 🌟 Ambil teks deskripsi mentah dari field 'body'
    final rawDescription = json['body'] ?? 'No content summary provided.';
    
    // 🌟 TRICK REGEX: Menghapus semua tag HTML seperti <p> atau </p> agar teks menjadi bersih standar korporat
    final cleanDescription = rawDescription.replaceAll(RegExp(r'<[^>]*>'), '');

    return NewsModel(
      title: json['headline'] ?? 'No Headline Available',
      description: cleanDescription, // 👈 Masukkan teks yang sudah glowing dan bersih!
      source: json['source']?['name'] ?? 'General Sports Network',
    );
  }
}