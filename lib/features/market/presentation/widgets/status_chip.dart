import 'package:flutter/material.dart';
import 'package:rate_now/core/theme/rate_colors.dart';
import 'package:rate_now/features/market/domain/rate_enums.dart';
import 'package:rate_now/l10n/app_strings.dart';

/// Small pill showing a rate's trust/freshness status.
class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final RateStatus status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tone = toneForStatus(theme, status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: tone.background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        context.s.statusLabel(status),
        style: theme.textTheme.labelMedium?.copyWith(
          color: tone.foreground,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// Resolves the colors for [status] from the active theme.
StatusTone toneForStatus(ThemeData theme, RateStatus status) {
  final colors = theme.extension<RateColors>()!;
  final scheme = theme.colorScheme;
  return switch (status) {
    RateStatus.verified => colors.verified,
    RateStatus.singleSource => colors.singleSource,
    RateStatus.manual => colors.manual,
    RateStatus.stale => colors.stale,
    RateStatus.sample => colors.sample,
    RateStatus.unavailable => StatusTone(
        foreground: scheme.onSurfaceVariant,
        background: scheme.surfaceContainerHighest,
      ),
  };
}
