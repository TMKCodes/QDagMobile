import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../app_constants.dart';
import '../app_providers.dart';
import '../l10n/l10n.dart';
import '../widgets/sheet_util.dart';
import '../widgets/sheet_widget.dart';
import 'package_licenses.dart';

String _titleOf(PackageLicenses package) =>
    package.name == kAppPackage ? kWalletTitle : package.name;

/// Lists the software in the app and under which license each is.
class LicensesSheet extends HookConsumerWidget {
  const LicensesSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final styles = ref.watch(stylesProvider);
    final l10n = l10nOf(context);

    final packages = useFuture(
      useMemoized(() => packageLicenses(LicenseRegistry.licenses)),
    );

    final Widget content;
    if (packages.data case final data?) {
      content = ListView.separated(
        itemCount: data.length,
        separatorBuilder: (_, __) => Divider(height: 2, color: theme.text15),
        itemBuilder: (context, index) {
          final package = data[index];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 28),
            title: Text(
              _titleOf(package),
              style: styles.textStyleSettingItemHeader,
            ),
            subtitle: Text(
              package.kinds.isEmpty
                  ? l10n.licenseOther
                  : package.kinds.join(', '),
              style: styles.textStyleSettingItemSubheader,
            ),
            trailing: Icon(Icons.chevron_right, color: theme.text60),
            onTap: () => Sheets.showAppHeightNineSheet(
              context: context,
              theme: theme,
              widget: PackageLicensesSheet(package: package),
            ),
          );
        },
      );
    } else if (packages.hasError) {
      content = Center(
        child: Text(l10n.somethingWentWrong, style: styles.textStyleParagraph),
      );
    } else {
      content = Center(
        child: CircularProgressIndicator(color: theme.primary),
      );
    }

    return SheetWidget(
      title: l10n.licenses,
      mainWidget: Material(type: MaterialType.transparency, child: content),
    );
  }
}

/// The license texts of one package.
class PackageLicensesSheet extends HookConsumerWidget {
  final PackageLicenses package;

  const PackageLicensesSheet({super.key, required this.package});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final styles = ref.watch(stylesProvider);

    // Null stands for the line between two licenses.
    final paragraphs = useMemoized(
      () => <LicenseParagraph?>[
        for (final (index, entry) in package.entries.indexed) ...[
          if (index > 0) null,
          ...entry.paragraphs,
        ],
      ],
      [package],
    );

    return SheetWidget(
      title: _titleOf(package),
      mainWidget: SelectionArea(
        child: ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          itemCount: paragraphs.length,
          itemBuilder: (context, index) {
            final paragraph = paragraphs[index];
            if (paragraph == null) {
              return Divider(height: 32, color: theme.text15);
            }
            final isCentered =
                paragraph.indent == LicenseParagraph.centeredIndent;
            return Padding(
              padding: EdgeInsetsDirectional.only(
                top: 8,
                start: isCentered ? 0 : 12.0 * paragraph.indent,
              ),
              child: Text(
                paragraph.text,
                textAlign: isCentered ? TextAlign.center : null,
                style: styles.textStyleParagraph.copyWith(fontSize: 13),
              ),
            );
          },
        ),
      ),
    );
  }
}
