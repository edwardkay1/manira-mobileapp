import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../config/constants.dart';

class CloudinaryService {
  static Future<String?> uploadImage(File imageFile) async {
    try {
      final req = http.MultipartRequest('POST', Uri.parse(Cloudinary.uploadUrl));
      req.fields['upload_preset'] = Cloudinary.uploadPreset;
      req.files.add(await http.MultipartFile.fromPath('file', imageFile.path));
      final res = await req.send();
      if (res.statusCode == 200) {
        final body = await res.stream.bytesToString();
        final json = jsonDecode(body) as Map<String, dynamic>;
        return json['secure_url'] as String?;
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  static Future<List<String>> uploadImages(List<File> files) async {
    final urls = <String>[];
    for (final f in files) {
      final url = await uploadImage(f);
      if (url != null) urls.add(url);
    }
    return urls;
  }
}
