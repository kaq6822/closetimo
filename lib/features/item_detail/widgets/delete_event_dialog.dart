// US3 T054c — wear 이벤트 삭제 확인 다이얼로그(FR-010b).
//
// 타임라인 wear 항목 long-press 메뉴의 "기록 삭제" 액션이 띄운다.
// 확정 시 EventRepository.deleteWearEvent(eventId) 호출은 호출 측에서 수행한다.

import 'package:flutter/material.dart';
import '../../../l10n/l10n.dart';

class DeleteEventDialog {
  /// Returns `true` when the user confirms deletion, `false` otherwise.
  static Future<bool> confirm(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.deleteWearTitle),
        content: Text(ctx.l10n.deleteWearBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(ctx.l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(ctx.l10n.delete),
          ),
        ],
      ),
    );
    return ok ?? false;
  }
}
