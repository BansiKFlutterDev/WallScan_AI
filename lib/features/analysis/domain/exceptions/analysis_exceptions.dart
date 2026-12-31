class AnalysisLimitReachedException implements Exception {
  const AnalysisLimitReachedException([
    this.message =
        'This device has already used all 5 included AI scans. The limit does not reset.',
  ]);

  final String message;

  @override
  String toString() => message;
}

class AnalysisApiKeyMissingException implements Exception {
  const AnalysisApiKeyMissingException([
    this.message =
        'Gemini API key is missing. Run with --dart-define=GEMINI_API_KEY=YOUR_KEY.',
  ]);

  final String message;

  @override
  String toString() => message;
}

class AnalysisNoInternetException implements Exception {
  const AnalysisNoInternetException([
    this.message =
        'No internet connection. Please turn on internet to scan.',
  ]);

  final String message;

  @override
  String toString() => message;
}

class AnalysisServiceException implements Exception {
  const AnalysisServiceException(this.message);

  final String message;

  @override
  String toString() => message;
}
