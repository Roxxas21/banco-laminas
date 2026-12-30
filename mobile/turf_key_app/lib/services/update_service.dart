import 'dart:convert';
import 'package:http/http.dart' as http;
class UpdateService {
  static const manifestUrl = String.fromEnvironment('TKS_MANIFEST_URL',defaultValue:'');
  Future<Map<String,dynamic>?> checkManifest() async {
    if (manifestUrl.isEmpty) return null;
    final response = await http.get(Uri.parse(manifestUrl));
    if (response.statusCode != 200) throw Exception('HTTP ${response.statusCode}');
    final value = jsonDecode(response.body);
    if (value is! Map<String,dynamic>) throw const FormatException('Manifesto inválido');
    return value;
  }
}
