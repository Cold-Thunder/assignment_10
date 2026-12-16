
import 'package:assignment/core/services/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/debug/debug_switch.dart';

/// Debug-only switches: fail the next load/save once, or serve an empty list.
class DebugSheet extends ConsumerWidget {
  const DebugSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flags = ref.watch(debugSwitchProvider);
    final notifier = ref.read(debugSwitchProvider.notifier);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(bottom: context.spacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text(
                'debug.title'.trim(),
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            SwitchListTile(
              title: Text('debug.fail_load'.trim()),
              value: flags.failNextLoad,
              onChanged: notifier.setFailNextLoad,
            ),
            SwitchListTile(
              title: Text('debug.fail_save'.trim()),
              value: flags.failNextSave,
              onChanged: notifier.setFailNextSave,
            ),
            SwitchListTile(
              title: Text('debug.serve_empty'.trim()),
              value: flags.serveEmpty,
              onChanged: notifier.setServeEmpty,
            ),
          ],
        ),
      ),
    );
  }
}
