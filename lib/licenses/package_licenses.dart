import 'package:flutter/foundation.dart';

/// This app's own name among the packages.
const kAppPackage = 'quantumdag_mobile';

/// A package in the app and the licenses it comes with.
@immutable
class PackageLicenses {
  final String name;
  final List<LicenseEntry> entries;

  /// The names of the licenses, such as MIT; empty when none is recognized.
  final List<String> kinds;

  const PackageLicenses({
    required this.name,
    required this.entries,
    required this.kinds,
  });
}

String _textOf(LicenseEntry entry) => entry is LicenseEntryWithLineBreaks
    ? entry.text
    : entry.paragraphs.map((paragraph) => paragraph.text).join('\n');

/// Every package that [licenses] covers: this app first, the others by name.
Future<List<PackageLicenses>> packageLicenses(
  Stream<LicenseEntry> licenses,
) async {
  final entries = <String, List<LicenseEntry>>{};
  final kinds = <String, Set<String>>{};
  final busy = Stopwatch()..start();
  await for (final entry in licenses) {
    // There are more than a thousand, so let the screen draw in between.
    if (busy.elapsedMilliseconds > 8) {
      await Future<void>.delayed(Duration.zero);
      busy.reset();
    }
    final kind = licenseKind(_textOf(entry));
    for (final package in entry.packages) {
      entries.putIfAbsent(package, () => []).add(entry);
      final known = kinds.putIfAbsent(package, () => {});
      if (kind != null) known.add(kind);
    }
  }
  int rank(String name) => name == kAppPackage ? 0 : 1;
  final names = entries.keys.toList()
    ..sort((a, b) {
      final byRank = rank(a).compareTo(rank(b));
      return byRank != 0
          ? byRank
          : a.toLowerCase().compareTo(b.toLowerCase());
    });
  return [
    for (final name in names)
      PackageLicenses(
        name: name,
        entries: entries[name]!,
        kinds: kinds[name]!.toList()..sort(),
      ),
  ];
}

final _whitespace = RegExp(r'[\s*/#]+');

/// The usual name of the license that [text] is, or null when it is another.
String? licenseKind(String text) {
  final words = text.replaceAll(_whitespace, ' ').toLowerCase();
  bool has(String part) => words.contains(part);

  if (has('sil open font license')) return 'OFL 1.1';
  if (has('mozilla public license')) return 'MPL 2.0';
  if (has('apache license')) return 'Apache 2.0';
  if (has('unicode license') || has('unicode, inc. license')) return 'Unicode';
  if (has('redistribution and use in source and binary forms')) {
    return has('neither the name') || has('may not be used to endorse')
        ? 'BSD 3-Clause'
        : 'BSD 2-Clause';
  }
  if (has('permission is hereby granted, free of charge')) return 'MIT';
  if (has('permission to use, copy, modify, and distribute this software') ||
      has('permission to use, copy, modify, and or distribute this software')) {
    return 'ISC';
  }
  if (has('origin of this software must not be misrepresented')) return 'zlib';
  return null;
}
