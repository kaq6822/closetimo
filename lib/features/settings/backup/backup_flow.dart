// #40 — 설정 화면의 백업·복원 흐름(진행 표시 → 확인 안내 → 결과 안내).
// specs/004-backup-restore/spec.md US1·US2, FR-006·FR-008.
// #48 FR-030 — 진행 중(파일 선택기·공유 시트 포함) 백업·복원을 다시 시작하지 않는다.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/tokens.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/widgets/toast.dart';
import '../../../data/backup/backup_format.dart';
import '../../../data/providers/app_providers.dart';
import 'backup_file_gateway.dart';
import '../../../l10n/l10n.dart';

/// 백업 또는 복원 흐름이 진행 중인가. 진행 표시 다이얼로그가 뜨기 전(파일 선택기)
/// 연속 탭으로 흐름이 겹치지 않게 한다. 앱(ProviderScope) 단위 상태다.
final _flowRunningProvider = StateProvider<bool>((ref) => false);

/// [flow]가 끝날 때까지 다른 백업·복원 시작을 무시한다.
Future<void> _exclusive(WidgetRef ref, Future<void> Function() flow) async {
  final running = ref.read(_flowRunningProvider.notifier);
  if (running.state) return;
  running.state = true;
  try {
    await flow();
  } finally {
    running.state = false;
  }
}

/// 백업 파일을 만들고 OS 공유 시트로 내보낸다.
Future<void> runBackup(BuildContext context, WidgetRef ref) =>
    _exclusive(ref, () => _backup(context, ref));

/// 백업 파일을 골라 검증하고, 확인을 받은 뒤 현재 옷장을 전체 교체한다.
Future<void> runRestore(BuildContext context, WidgetRef ref) =>
    _exclusive(ref, () => _restore(context, ref));

Future<void> _backup(BuildContext context, WidgetRef ref) async {
  final repo = ref.read(backupRepositoryProvider);
  final gateway = ref.read(backupFileGatewayProvider);

  final subject = context.l10n.backupSubject;

  final BackupExport export;
  try {
    export = await _withProgress(
      context,
      context.l10n.backupCreating,
      () async => repo.createBackup(await gateway.workDirectory()),
    );
  } catch (e) {
    debugPrint('Backup creation failed: $e');
    if (context.mounted) {
      await _showError(context, context.l10n.backupFailed, e);
    }
    return;
  }

  final bool shared;
  try {
    shared = await gateway.share(export.file, subject: subject);
  } catch (e) {
    debugPrint('Backup share failed: $e');
    if (context.mounted) {
      await _showError(context, context.l10n.backupExportFailed, e);
    }
    return;
  }
  if (!context.mounted) return;
  if (!shared) {
    showClosetimoToast(context, context.l10n.backupCanceled);
    return;
  }
  final missing = export.missingImageCount;
  showClosetimoToast(
    context,
    missing == 0
        ? context.l10n.backupExported
        : context.l10n.backupExportedMissing(missing),
  );
}

Future<void> _restore(BuildContext context, WidgetRef ref) async {
  final repo = ref.read(backupRepositoryProvider);
  final gateway = ref.read(backupFileGatewayProvider);

  final ValidatedBackup preview;
  final BackupCounts current;
  try {
    final file = await gateway.pickBackupFile();
    if (file == null) {
      if (context.mounted) {
        showClosetimoToast(context, context.l10n.restoreCanceled);
      }
      return;
    }
    if (!context.mounted) return;
    preview = await _withProgress(
      context,
      context.l10n.backupChecking,
      () => repo.inspect(file),
    );
    current = await repo.currentCounts();
  } catch (e) {
    debugPrint('Backup inspection failed: $e');
    if (context.mounted) {
      await _showError(context, context.l10n.restoreUnavailable, e);
    }
    return;
  }
  if (!context.mounted) return;

  final confirmed = await _confirmRestore(context, preview, current);
  if (!context.mounted) return;
  if (!confirmed) {
    showClosetimoToast(context, context.l10n.restoreCanceled);
    return;
  }

  final RestoreResult result;
  try {
    result = await _withProgress(
      context,
      context.l10n.restoring,
      () => repo.restore(preview),
    );
  } catch (e) {
    debugPrint('Restore failed: $e');
    if (context.mounted) {
      await _showError(context, context.l10n.restoreFailed, e);
    }
    return;
  }
  if (!context.mounted) return;
  showClosetimoToast(
    context,
    context.l10n.restoreDone(result.counts.items, result.counts.wearEvents),
  );
}

/// 실패 원인별 안내 문구(FR-008). 백업·복원 예외는 모두 기존 데이터를 바꾸지 않는다.
@visibleForTesting
String backupErrorMessage(Object error, AppLocalizations l) => switch (error) {
  BackupFormatException() => l.backupErrorFormat,
  BackupVersionException(isNewer: true) => l.backupErrorNewer,
  BackupVersionException() => l.backupErrorVersion,
  BackupStorageFullException() => l.backupErrorStorage,
  BackupIoException() => l.backupErrorIo,
  _ => l.backupErrorUnknown,
};

Future<void> _showError(BuildContext context, String title, Object error) {
  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title),
      content: Text(
        ctx.l10n.backupErrorDialogBody(backupErrorMessage(error, ctx.l10n)),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: Text(ctx.l10n.ok),
        ),
      ],
    ),
  );
}

Future<bool> _confirmRestore(
  BuildContext context,
  ValidatedBackup preview,
  BackupCounts current,
) async {
  final created = formatDateTime(preview.createdAt, context.l10n);
  final b = preview.counts;
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(ctx.l10n.restoreDialogTitle),
      content: Text(
        ctx.l10n.restoreDialogBody(
          created,
          b.items,
          b.wearEvents,
          b.images,
          current.items,
          current.wearEvents,
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(ctx.l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(ctx.l10n.restore),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// [task]가 끝날 때까지 닫을 수 없는 진행 표시를 띄운다.
Future<T> _withProgress<T>(
  BuildContext context,
  String message,
  Future<T> Function() task,
) async {
  final navigator = Navigator.of(context, rootNavigator: true);
  unawaited(
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      useRootNavigator: true,
      builder: (_) => PopScope(
        canPop: false,
        child: AlertDialog(
          content: Row(
            children: [
              const CircularProgressIndicator.adaptive(),
              const SizedBox(width: ClosetimoSpacing.space20),
              Expanded(child: Text(message)),
            ],
          ),
        ),
      ),
    ),
  );
  try {
    return await task();
  } finally {
    navigator.pop();
  }
}
