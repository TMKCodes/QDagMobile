import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

const _channel = MethodChannel('org.quantumdag.mobile/screen');

int _holders = 0;

/// Keeps the screen out of screenshots, recordings and the app switcher while
/// the calling widget is shown, for widgets that show or take the recovery
/// phrase. Android only.
void useSecureScreen() {
  useEffect(() {
    // Two such widgets overlap while one page replaces another.
    if (_holders++ == 0) _setSecure(true);
    return () {
      if (--_holders == 0) _setSecure(false);
    };
  }, const []);
}

Future<void> _setSecure(bool secure) async {
  try {
    await _channel.invokeMethod<void>('setSecure', secure);
  } on MissingPluginException {
    // Not on this platform.
  } on PlatformException {
    // The phrase must be reachable even then.
  }
}
