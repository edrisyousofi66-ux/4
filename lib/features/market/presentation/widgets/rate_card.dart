import 'package:flutter/material.dart';
import 'package:rate_now/core/utils/number_formatter.dart';
import 'package:rate_now/core/utils/time_format.dart';
import 'package:rate_now/features/market/domain/market_rate.dart';
import 'package:rate_now/features/market/domain/rate_enums.dart';
import 'package:rate_now/features/market/presentation/widgets/status_chip.dart';
import 'package:rate_now/l10n/app_strings.dart';

/// Shows one [MarketRate] in any status.
///
/// * unavailable: only "information not available" is shown, never a number;
/// * sample: always carries a visible "sample and unreal" notice;
/// * real statuses: source name and publish time are shown.
class RateCard extends StatelessWidget {
  const RateCard({super.key, required this.rate});

  final MarketRate rate;

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final digits = context.digitStyle;
    final title =
        rate.city != null ? s.cityName(rate.city!) : s.rateTypeName(rate.type);

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        s.pairLabel(rate.base, rate.quote),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                StatusChip(status: rate.status),
              ],
            ),
            const SizedBox(height: 14),
            if (!rate.hasValues)
              const _UnavailableBody()
            else
              _ValuesBody(rate: rate, digits: digits),
            if (rate.isSample) ...[
              const SizedBox(height: 12),
              const _SampleNotice(),
            ],
          ],
        ),
      ),
    );
  }
}

class _UnavailableBody extends StatelessWidget {
  const _UnavailableBody();

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.info_outline, size: 20, color: scheme.onSurfaceVariant),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                s.dataUnavailable,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                s.dataUnavailableHint,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ValuesBody extends StatelessWidget {
  const _ValuesBody({required this.rate, required this.digits});

  final MarketRate rate;
  final DigitStyle digits;

  @override
  Widget build(BuildContext context) {
    final s = context.s;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final formatter = NumberFormatter(digits);
    String fmt(double v) =>
        formatter.format(v, maxFractionDigits: 4, minFractionDigits: 2);

    final metrics = <(String, String)>[
      if (rate.buy != null) (s.buy, fmt(rate.buy!)),
      if (rate.sell != null) (s.sell, fmt(rate.sell!)),
      if (rate.value != null) (s.rateTypeName(rate.type), fmt(rate.value!)),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final metric in metrics)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      metric.$1,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      metric.$2,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        if (rate.unit != 1) ...[
          const SizedBox(height: 6),
          Text(
            s.perUnits(
              formatter.format(rate.unit, maxFractionDigits: 0),
            ),
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
        if (rate.sourceName != null || rate.publishedAt != null) ...[
          const SizedBox(height: 12),
          if (rate.sourceName != null)
            Text(
              '${s.source}: ${rate.sourceName}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          if (rate.publishedAt != null)
            Text(
              '${s.publishedAt}: ${formatTimestamp(rate.publishedAt!, digits)}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
        ],
      ],
    );
  }
}

class _SampleNotice extends StatelessWidget {
  const _SampleNotice();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tone = toneForStatus(theme, RateStatus.sample);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: tone.background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(Icons.science_outlined, size: 18, color: tone.foreground),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              context.s.sampleDataNotice,
              style: theme.textTheme.bodySmall?.copyWith(
                color: tone.foreground,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
