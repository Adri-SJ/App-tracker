import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;

class CloudinaryService {

  final String cloudName = "dcamsdpws";
  final String uploadPreset = "flutter_upload";

  Future<String?> uploadImage(File imageFile) async {
    final url =
        "https://api.cloudinary.com/v1_1/$cloudName/image/upload";

    final request = http.MultipartRequest("POST", Uri.parse(url));

    request.fields['upload_preset'] = uploadPreset;

    request.files.add(
      await http.MultipartFile.fromPath(
        'file',
        imageFile.path,
      ),
    );

    final response = await request.send();

    if (response.statusCode == 200) {
      final responseData =
          jsonDecode(await response.stream.bytesToString());

      return responseData['secure_url'];
    } else {
      return null;
    }
  }
}