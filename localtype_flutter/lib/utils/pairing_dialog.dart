import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../providers/local_type_provider.dart';

/// 设备配对验证码输入框。
///
/// 由 MainScreen（应用根级常驻页面）统一调用：无论用户当前停留在
/// 哪个标签页，其 context 都始终有效，避免页面被销毁后 context 失效
/// 导致收到 pairingcoderequired 时输入框无法弹出。
Future<void> showPairingDialog(
  BuildContext context,
  LocalTypeProvider provider,
  String message,
) {
  final codeController = TextEditingController();
  return showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) {
      final theme = Theme.of(ctx);
      return AlertDialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        icon: Icon(Icons.lock_outline,
            size: 40, color: theme.colorScheme.primary),
        title: const Text('设备配对'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message.isEmpty ? '请输入电脑端弹窗中显示的 6 位验证码' : message,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            TextField(
              controller: codeController,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              maxLength: 6,
              style: const TextStyle(
                  fontSize: 28,
                  letterSpacing: 12,
                  fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                counterText: '',
                filled: true,
                fillColor: theme.colorScheme.surfaceContainerHighest,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              ),
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              provider.disconnect();
            },
            child: const Text('取消'),
          ),
          FilledButton(
            onPressed: () {
              final code = codeController.text.trim();
              if (code.isNotEmpty) {
                Navigator.pop(ctx);
                provider.submitPairingCode(code);
              }
            },
            child: const Text('确认'),
          ),
        ],
      );
    },
  );
}
