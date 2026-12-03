import '../../../core/theme/tokens.dart';
import 'dart:convert';
import 'dart:typed_data';

import 'package:file_selector/file_selector.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/l10n/l10n.dart';
import '../../../data/repositories/activity_repository.dart';
import 'toolkit_transfer.dart';

/// Test hooks, same pattern as SessionExportService: platform file pickers
/// and the share sheet can't run under `flutter test`.
Future<Uint8List?> Function()? pickImportFileOverride;
Future<void> Function(String name, Uint8List bytes, String mime)?
shareFileOverride;

Future<void> shareFile(String name, Uint8List bytes, String mime) async {
  final override = shareFileOverride;
  if (override != null) return override(name, bytes, mime);
  await SharePlus.instance.share(
    ShareParams(
      files: [XFile.fromData(bytes, mimeType: mime, name: name)],
      fileNameOverrides: [name],
    ),
  );
}

String _stamp() {
  final now = DateTime.now();
  String two(int v) => v.toString().padLeft(2, '0');
  return '${now.year}${two(now.month)}${two(now.day)}-${two(now.hour)}${two(now.minute)}';
}

Future<void> showTransferMenu(BuildContext context) async {
  final l10n = context.l10n;
  await showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.upload_rounded),
            title: Text(l10n.export),
            onTap: () {
              Navigator.pop(sheetContext);
              exportToolkit(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.download_rounded),
            title: Text(l10n.importAction),
            onTap: () {
              Navigator.pop(sheetContext);
              importToolkit(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.table_chart_outlined),
            title: Text(l10n.exportCsvAction),
            onTap: () {
              Navigator.pop(sheetContext);
              exportHistoryCsv(context);
            },
          ),
        ],
      ),
    ),
  );
}

Future<void> exportHistoryCsv(BuildContext context) async {
  final csv = ToolkitTransfer.historyCsv(ActivityRepository.instance.records);
  await _guard(
    context,
    () => shareFile(
      'flip-focus-history-${_stamp()}.csv',
      Uint8List.fromList(utf8.encode(csv)),
      'text/csv',
    ),
  );
}

Future<void> exportToolkit(BuildContext context) async {
  final selection = await showDialog<ExportSelection>(
    context: context,
    builder: (_) => const _ExportDialog(),
  );
  if (selection == null || !context.mounted) return;
  final json = const JsonEncoder.withIndent(
    '  ',
  ).convert(ToolkitTransfer.buildExport(selection));
  await _guard(
    context,
    () => shareFile(
      'flip-focus-timers-${_stamp()}.json',
      Uint8List.fromList(utf8.encode(json)),
      'application/json',
    ),
  );
}

Future<void> _guard(BuildContext context, Future<void> Function() run) async {
  try {
    await run();
  } on Object {
    if (!context.mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(context.l10n.exportFailed)));
  }
}

Future<void> importToolkit(BuildContext context) async {
  final l10n = context.l10n;
  final messenger = ScaffoldMessenger.of(context);
  Uint8List? bytes;
  try {
    bytes = await (pickImportFileOverride ?? _pickFile)();
  } on Object {
    bytes = null;
  }
  if (bytes == null || !context.mounted) return;
  final ImportPreview preview;
  try {
    preview = ToolkitTransfer.parse(bytes);
  } on FormatException {
    messenger.showSnackBar(SnackBar(content: Text(l10n.importInvalidFile)));
    return;
  }
  if (preview.isEmpty) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.nothingToImport)));
    return;
  }
  final ok = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.importPreviewTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (preview.programs.isNotEmpty)
            Text('• ${l10n.importPreviewPrograms(preview.programs.length)}'),
          if (preview.records.isNotEmpty)
            Text('• ${l10n.importPreviewRecords(preview.records.length)}'),
          if (preview.settings != null || preview.presets != null)
            Text('• ${l10n.importPreviewSettings}'),
          if (preview.invalid > 0)
            Padding(
              padding: const EdgeInsets.only(top: Space.sm),
              child: Text(
                l10n.importPreviewInvalid(preview.invalid),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(l10n.importAction),
        ),
      ],
    ),
  );
  if (ok != true) return;
  try {
    final (added, skipped) = await ToolkitTransfer.apply(preview);
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.importDone(added, skipped))),
    );
  } on Object {
    messenger.showSnackBar(SnackBar(content: Text(l10n.importInvalidFile)));
  }
}

Future<Uint8List?> _pickFile() async {
  final file = await openFile(
    acceptedTypeGroups: const [
      XTypeGroup(
        label: 'JSON',
        extensions: ['json'],
        mimeTypes: ['application/json', 'text/plain'],
      ),
    ],
  );
  return file?.readAsBytes();
}

class _ExportDialog extends StatefulWidget {
  const _ExportDialog();

  @override
  State<_ExportDialog> createState() => _ExportDialogState();
}

class _ExportDialogState extends State<_ExportDialog> {
  bool _settings = true;
  bool _presets = true;
  bool _programs = true;
  bool _history = true;
  int _days = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final any = _settings || _presets || _programs || _history;
    return AlertDialog(
      title: Text(l10n.exportWhatTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CheckboxListTile(
              title: Text(l10n.exportEverything),
              value: _settings && _presets && _programs && _history,
              onChanged: (v) => setState(
                () => _settings = _presets = _programs = _history = v ?? false,
              ),
            ),
            const Divider(),
            CheckboxListTile(
              title: Text(l10n.exportSettingsOnly),
              value: _settings,
              onChanged: (v) => setState(() => _settings = v ?? false),
            ),
            CheckboxListTile(
              title: Text(l10n.exportPresetsOnly),
              value: _presets,
              onChanged: (v) => setState(() => _presets = v ?? false),
            ),
            CheckboxListTile(
              title: Text(l10n.exportProgramsOnly),
              value: _programs,
              onChanged: (v) => setState(() => _programs = v ?? false),
            ),
            CheckboxListTile(
              title: Text(l10n.exportHistoryOnly),
              value: _history,
              onChanged: (v) => setState(() => _history = v ?? false),
            ),
            if (_history)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.lg),
                child: DropdownButtonFormField<int>(
                  initialValue: _days,
                  decoration: InputDecoration(
                    labelText: l10n.exportPeriodLabel,
                  ),
                  items: [
                    DropdownMenuItem(value: 0, child: Text(l10n.periodAll)),
                    DropdownMenuItem(value: 30, child: Text(l10n.periodLast30)),
                    DropdownMenuItem(value: 7, child: Text(l10n.periodLast7)),
                  ],
                  onChanged: (v) => setState(() => _days = v ?? 0),
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: any
              ? () => Navigator.pop(
                  context,
                  ExportSelection(
                    settings: _settings,
                    presets: _presets,
                    programs: _programs,
                    history: _history,
                    historySince: _days == 0
                        ? null
                        : DateTime.now().subtract(Duration(days: _days)),
                  ),
                )
              : null,
          child: Text(l10n.export),
        ),
      ],
    );
  }
}
