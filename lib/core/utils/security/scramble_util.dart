import 'dart:math';

class ScrambleUtil {
  static void scramble(dynamic input, {int keyLength = 8}) {
    // Generate a random key of the specified length
    var rng = Random.secure();
    var keyBytes = List<int>.generate(keyLength, (_) => rng.nextInt(256));

    // Perform the XOR operation on each pair of bytes, wrapping around the key if needed
    for (int i = 0; i < input.length; i++) {
      input[i] ^= keyBytes[i % keyBytes.length];
    }
  }
}
