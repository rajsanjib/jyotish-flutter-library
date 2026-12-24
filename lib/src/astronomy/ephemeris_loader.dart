import 'dart:io';

import 'package:path/path.dart' as p;

/// Pure-Dart helper for provisioning Swiss Ephemeris `.se1` data files
/// into a writable filesystem directory before calling `Jyotish.initialize`.
///
/// Works identically in headless Dart servers and Flutter apps (via a
/// `loadBytes` callback wrapping `rootBundle.load`).
class EphemerisLoader {
  EphemerisLoader._();

  /// Standard Swiss Ephemeris 1800–2400 AD data files required for full
  /// planetary, lunar, and asteroid precision (avoiding Moshier fallback).
  static const List<String> standardFiles = [
    'seas_18.se1',
    'semo_18.se1',
    'sepl_18.se1',
  ];

  /// Returns `true` if all [files] exist and are non-empty inside [directory].
  static bool hasStandardFiles(
    String directory, {
    List<String> files = standardFiles,
  }) {
    final dir = Directory(directory);
    if (!dir.existsSync()) return false;
    for (final name in files) {
      final f = File(p.join(directory, name));
      if (!f.existsSync() || f.lengthSync() == 0) {
        return false;
      }
    }
    return true;
  }

  /// Writes [files] (`filename -> bytes`) into [targetDirectory] if missing
  /// (or always if [overwrite] is `true`), returning the absolute path.
  static Future<String> ensureFromBytes({
    required String targetDirectory,
    required Map<String, List<int>> files,
    bool overwrite = false,
  }) async {
    final dir = Directory(p.absolute(targetDirectory));
    if (!dir.existsSync()) {
      await dir.create(recursive: true);
    }
    for (final entry in files.entries) {
      final outFile = File(p.join(dir.path, entry.key));
      if (overwrite || !outFile.existsSync() || outFile.lengthSync() == 0) {
        await outFile.writeAsBytes(entry.value, flush: true);
      }
    }
    return dir.path;
  }

  /// Provisions [files] into [targetDirectory] using an async [loadBytes]
  /// callback (for example, `rootBundle.load` in Flutter or asset/HTTP fetch
  /// on a Dart server), returning the absolute directory path.
  static Future<String> ensureFromLoader({
    required String targetDirectory,
    required Future<List<int>> Function(String filename) loadBytes,
    List<String> files = standardFiles,
    bool overwrite = false,
  }) async {
    final dir = Directory(p.absolute(targetDirectory));
    if (!dir.existsSync()) {
      await dir.create(recursive: true);
    }
    for (final name in files) {
      final outFile = File(p.join(dir.path, name));
      if (overwrite || !outFile.existsSync() || outFile.lengthSync() == 0) {
        final bytes = await loadBytes(name);
        await outFile.writeAsBytes(bytes, flush: true);
      }
    }
    return dir.path;
  }
}
