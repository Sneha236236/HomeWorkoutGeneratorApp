import 'dart:convert';
import 'package:http/http.dart' as http;

class VideoApiService {
  // Replace with your mock JSON endpoint
  final String url = 'https://mocki.io/v1/your-mock-id';

  Future<List<Map<String, dynamic>>> fetchVideos() async {
    final r = await http.get(Uri.parse(url));
    if (r.statusCode == 200) {
      final list = jsonDecode(r.body) as List<dynamic>;
      return list.map((e) => e as Map<String, dynamic>).toList();
    } else {
      throw Exception('Failed to load videos');
    }
  }
}
