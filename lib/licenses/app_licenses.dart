import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

typedef _Bundled = ({List<String> names, List<String> files});

const _apache = 'assets/licenses/apache_2_0.txt';

/// What the app contains besides Dart packages and Flutter, whose licenses
/// Flutter collects by itself.
const List<_Bundled> _everywhere = [
  (names: ['bech32'], files: ['assets/licenses/bech32.txt']),
  (names: ['bip32'], files: ['lib/qdag/bip32/LICENSE']),
  (names: ['bip39'], files: ['lib/qdag/bip39/LICENSE']),
  (names: ['bip340'], files: ['lib/qdag/bip340/LICENSE']),
  (names: ['bs58check'], files: ['lib/qdag/bs58check/LICENSE']),
  // The node's protocol files, which the gRPC client is made from.
  (names: ['kaspad'], files: ['assets/licenses/kaspad.txt']),
  (names: ['AppIcons (font)'], files: ['assets/licenses/app_icons.txt']),
  (names: ['Comfortaa (font)'], files: ['assets/licenses/comfortaa.txt']),
  (names: ['Nunito Sans (font)'], files: ['assets/licenses/nunito_sans.txt']),
  (
    names: ['Overpass Mono (font)'],
    files: ['assets/licenses/overpass_mono.txt'],
  ),
  (names: ['Roboto Mono (font)'], files: ['assets/licenses/roboto_mono.txt']),
];

/// The libraries that plugins bring into the Android app. To list them, run
/// in android: ./gradlew :app:dependencies --configuration releaseRuntimeClasspath
const List<_Bundled> _android = [
  (
    names: [
      'AndroidX',
      'Apache Commons IO',
      'Error Prone annotations',
      'Gson',
      'Guava ListenableFuture',
      'JetBrains annotations',
      'JSpecify',
      'JSR 305 annotations',
      'Kotlin',
      'kotlinx.coroutines',
      'microG SafeParcel',
      'Okio',
      'ReLinker',
      'Tink',
      'ZXing',
      'ZXing Android Embedded',
    ],
    files: [_apache],
  ),
  (names: ['Apache Tika'], files: ['assets/licenses/tika_notice.txt', _apache]),
  (names: ['Protocol Buffers'], files: ['assets/licenses/protobuf.txt']),
  (names: ['SLF4J'], files: ['assets/licenses/slf4j.txt']),
];

/// The libraries that plugins bring into the iOS app.
const List<_Bundled> _ios = [
  (
    names: ['DKImagePickerController'],
    files: ['assets/licenses/dk_image_picker.txt'],
  ),
  (names: ['DKPhotoGallery'], files: ['assets/licenses/dk_photo_gallery.txt']),
  (
    names: ['MTBBarcodeScanner'],
    files: ['assets/licenses/mtb_barcode_scanner.txt'],
  ),
  (names: ['SDWebImage'], files: ['assets/licenses/sdwebimage.txt']),
  (names: ['SwiftyGif'], files: ['assets/licenses/swifty_gif.txt']),
];

/// Adds what Flutter doesn't know of to the licenses it collects.
void registerAppLicenses() => LicenseRegistry.addLicense(appLicenses);

@visibleForTesting
Stream<LicenseEntry> appLicenses() async* {
  final bundled = [
    ..._everywhere,
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) ..._android,
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) ..._ios,
  ];
  for (final (:names, :files) in bundled) {
    final texts = [for (final file in files) await rootBundle.loadString(file)];
    yield LicenseEntryWithLineBreaks(names, texts.join('\n\n'));
  }
}
