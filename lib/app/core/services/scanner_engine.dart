class ScannerEngine {
  const ScannerEngine();

  List<String> extractNumbers(String text) {
    return RegExp(r'\b\d{1,3}\b')
        .allMatches(text)
        .map((e) => e.group(0)!)
        .toList();
  }
}