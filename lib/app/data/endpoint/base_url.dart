import 'dart:io' show Platform;

/// Genymotion reaches the host machine through 10.0.3.2.
final String baseUrl = Platform.isAndroid
    ? 'http://10.0.3.2:8001/api/v1'
    : 'http://127.0.0.1:8001/api/v1';
