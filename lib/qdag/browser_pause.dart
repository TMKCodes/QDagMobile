const _isBrowser = bool.fromEnvironment('dart.library.js_interop');

final _sincePause = Stopwatch()..start();

/// Call this between the steps of long calculations. A browser has no
/// isolates, so they would freeze the page. This lets it draw and take clicks
/// about ten times a second. It does nothing on other systems.
Future<void> pauseForBrowser() async {
  if (!_isBrowser || _sincePause.elapsedMilliseconds < 100) {
    return;
  }
  // Microtasks do not let the browser in, but a timer does.
  await Future<void>.delayed(Duration.zero);
  _sincePause.reset();
}

/// How many steps of a calculation to do between pauses, of [count] in all.
int stepsBetweenPauses(int count) => _isBrowser ? 1 : count;
