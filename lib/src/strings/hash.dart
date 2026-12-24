import 'dart:convert';

/// Extensions for hashing strings.
extension ErgoStringHashX on String {
  /// Returns the SHA-256 hash of this string, as lowercase hex.
  ///
  /// Uses UTF-8 encoding for the input. Zero dependencies — pure Dart
  /// SHA-256 implementation.
  ///
  /// ```dart
  /// 'hello'.ergoToSha256();
  /// // "2cf24dba5fb0a30e26e83b2ac5b9e29e1b161e5c1fa7425e73043362938b9824"
  /// ```
  String ergoToSha256() {
    final bytes = utf8.encode(this);
    final digest = _sha256(bytes);
    return digest;
  }
}

/// Pure Dart SHA-256 implementation.
///
/// Based on FIPS 180-4. Returns a lowercase hex string.
String _sha256(List<int> input) {
  // SHA-256 initial hash values
  const h0 = 0x6a09e667;
  const h1 = 0xbb67ae85;
  const h2 = 0x3c6ef372;
  const h3 = 0xa54ff53a;
  const h4 = 0x510e527f;
  const h5 = 0x9b05688c;
  const h6 = 0x1f83d9ab;
  const h7 = 0x5be0cd19;

  // SHA-256 round constants
  const k = <int>[
    0x428a2f98,
    0x71374491,
    0xb5c0fbcf,
    0xe9b5dba5,
    0x3956c25b,
    0x59f111f1,
    0x923f82a4,
    0xab1c5ed5,
    0xd807aa98,
    0x12835b01,
    0x243185be,
    0x550c7dc3,
    0x72be5d74,
    0x80deb1fe,
    0x9bdc06a7,
    0xc19bf174,
    0xe49b69c1,
    0xefbe4786,
    0x0fc19dc6,
    0x240ca1cc,
    0x2de92c6f,
    0x4a7484aa,
    0x5cb0a9dc,
    0x76f988da,
    0x983e5152,
    0xa831c66d,
    0xb00327c8,
    0xbf597fc7,
    0xc6e00bf3,
    0xd5a79147,
    0x06ca6351,
    0x14292967,
    0x27b70a85,
    0x2e1b2138,
    0x4d2c6dfc,
    0x53380d13,
    0x650a7354,
    0x766a0abb,
    0x81c2c92e,
    0x92722c85,
    0xa2bfe8a1,
    0xa81a664b,
    0xc24b8b70,
    0xc76c51a3,
    0xd192e819,
    0xd6990624,
    0xf40e3585,
    0x106aa070,
    0x19a4c116,
    0x1e376c08,
    0x2748774c,
    0x34b0bcb5,
    0x391c0cb3,
    0x4ed8aa4a,
    0x5b9cca4f,
    0x682e6ff3,
    0x748f82ee,
    0x78a5636f,
    0x84c87814,
    0x8cc70208,
    0x90befffa,
    0xa4506ceb,
    0xbef9a3f7,
    0xc67178f2,
  ];

  // Pre-processing: add padding
  final bitLength = input.length * 8;
  final padded = <int>[...input, 0x80];
  while (padded.length % 64 != 56) {
    padded.add(0);
  }
  for (var i = 7; i >= 0; i--) {
    padded.add((bitLength >> (i * 8)) & 0xff);
  }

  // Process each 64-byte chunk
  var hh0 = h0, hh1 = h1, hh2 = h2, hh3 = h3;
  var hh4 = h4, hh5 = h5, hh6 = h6, hh7 = h7;

  for (var chunk = 0; chunk < padded.length; chunk += 64) {
    final w = List<int>.filled(64, 0);
    for (var i = 0; i < 16; i++) {
      w[i] = (padded[chunk + i * 4] << 24) |
          (padded[chunk + i * 4 + 1] << 16) |
          (padded[chunk + i * 4 + 2] << 8) |
          padded[chunk + i * 4 + 3];
    }
    for (var i = 16; i < 64; i++) {
      final s0 = _rotr(w[i - 15], 7) ^ _rotr(w[i - 15], 18) ^ (w[i - 15] >> 3);
      final s1 = _rotr(w[i - 2], 17) ^ _rotr(w[i - 2], 19) ^ (w[i - 2] >> 10);
      w[i] = (w[i - 16] + s0 + w[i - 7] + s1) & 0xffffffff;
    }

    var a = hh0, b = hh1, c = hh2, d = hh3;
    var e = hh4, f = hh5, g = hh6, h = hh7;

    for (var i = 0; i < 64; i++) {
      final s1 = _rotr(e, 6) ^ _rotr(e, 11) ^ _rotr(e, 25);
      final ch = (e & f) ^ (~e & g);
      final temp1 = (h + s1 + ch + k[i] + w[i]) & 0xffffffff;
      final s0 = _rotr(a, 2) ^ _rotr(a, 13) ^ _rotr(a, 22);
      final maj = (a & b) ^ (a & c) ^ (b & c);
      final temp2 = (s0 + maj) & 0xffffffff;

      h = g;
      g = f;
      f = e;
      e = (d + temp1) & 0xffffffff;
      d = c;
      c = b;
      b = a;
      a = (temp1 + temp2) & 0xffffffff;
    }

    hh0 = (hh0 + a) & 0xffffffff;
    hh1 = (hh1 + b) & 0xffffffff;
    hh2 = (hh2 + c) & 0xffffffff;
    hh3 = (hh3 + d) & 0xffffffff;
    hh4 = (hh4 + e) & 0xffffffff;
    hh5 = (hh5 + f) & 0xffffffff;
    hh6 = (hh6 + g) & 0xffffffff;
    hh7 = (hh7 + h) & 0xffffffff;
  }

  // Produce the final hash as hex
  final digest = [hh0, hh1, hh2, hh3, hh4, hh5, hh6, hh7];
  final buffer = StringBuffer();
  for (final word in digest) {
    buffer.write(word.toRadixString(16).padLeft(8, '0'));
  }
  return buffer.toString();
}

/// 32-bit rotate right.
int _rotr(int x, int n) {
  return ((x >> n) | (x << (32 - n))) & 0xffffffff;
}
