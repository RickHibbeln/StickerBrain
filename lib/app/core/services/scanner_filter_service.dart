class ScannerFilterService {
  const ScannerFilterService();

  List<String> filter(
    Iterable<String> recognized,
    Iterable<String> validNumbers,
  ) {
    final valid = validNumbers.toSet();

    return recognized
        .where((e) => valid.contains(e))
        .toSet()
        .toList()
      ..sort(_sort);
  }

  int _sort(String a, String b) {
    final ai = int.tryParse(a) ?? 999999;
    final bi = int.tryParse(b) ?? 999999;
    return ai.compareTo(bi);
  }
}