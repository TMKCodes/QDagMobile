import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import 'block_explorers.dart';
import 'setting_item.dart';

class BlockExplorerSetting extends SettingSelectionItem {
  final BlockExplorer? explorer;

  const BlockExplorerSetting(this.explorer);

  @override
  String getDisplayName(BuildContext context) =>
      explorer?.url ?? l10nOf(context).blockExplorerNone;
}
