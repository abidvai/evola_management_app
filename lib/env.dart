import 'package:flutter_dotenv/flutter_dotenv.dart';

class EnvHandler {
  
  String googleMapApiKey;
  static EnvHandler? _instance;

  EnvHandler({required this.googleMapApiKey});

  static EnvHandler load() {
    _instance ??= EnvHandler(
      googleMapApiKey: dotenv.env['GOOGLE_MAPS_API_KEY']!,
    );

    return _instance!;
  }
}