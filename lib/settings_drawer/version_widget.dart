import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../core/core_providers.dart';

class VersionWidget extends HookConsumerWidget {
  const VersionWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final styles = ref.watch(stylesProvider);

    final packageInfo = useFuture(
      PackageInfo.fromPlatform().then((value) => 'v${value.version}'),
    );

    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(packageInfo.data ?? '', style: styles.textStyleVersion),
        ],
      ),
    );
  }
}
