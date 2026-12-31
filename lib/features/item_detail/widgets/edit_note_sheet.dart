// US3 T054b — wear 이벤트 메모 편집 시트(FR-010a).
//
// 타임라인 wear 항목 long-press 메뉴의 "메모 편집" 액션이 띄운다.
// WearRecordSheet과 동일한 단일행 ≤80자 제약 + 초기값 prefill.

import 'package:flutter/material.dart';

import '../../../core/widgets/note_sheet_scaffold.dart';
import '../../../l10n/l10n.dart';

class EditNoteResult {
  const EditNoteResult(this.note);
  final String? note;
}

class EditNoteSheet extends StatelessWidget {
  const EditNoteSheet({required this.initial, super.key});

  final String? initial;

  static Future<EditNoteResult?> show(
    BuildContext context, {
    required String? initial,
  }) {
    return showModalBottomSheet<EditNoteResult>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => EditNoteSheet(initial: initial),
    );
  }

  @override
  Widget build(BuildContext context) {
    return NoteSheetScaffold(
      title: context.l10n.editNote,
      subtitle: context.l10n.editNoteSubtitle,
      hint: context.l10n.editNoteExample,
      initial: initial,
      confirmLabel: context.l10n.save,
      confirmIcon: Icons.check_rounded,
      onConfirm: (note) => Navigator.of(context).pop(EditNoteResult(note)),
    );
  }
}
