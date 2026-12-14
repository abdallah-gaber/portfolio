import 'package:flutter/material.dart';
import 'package:url_launcher/link.dart';

import '../../../core/theme/app_theme.dart';

class NusukProjectSpotlight extends StatelessWidget {
  const NusukProjectSpotlight({super.key});

  static final _projectUri = Uri.https('nusuk.abdallahgaber.dev', '/');

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final isDark = AppColors.isDark(context);
    final accent = isDark ? const Color(0xFF9DDAC4) : const Color(0xFF185343);
    final muted = AppColors.secondaryText(context);
    final preview = Padding(
      padding: const EdgeInsets.all(12),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 580),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: AspectRatio(
              aspectRatio: 820 / 589,
              child: Image.asset(
                'assets/images/nusuk-codes-hub.webp',
                fit: BoxFit.cover,
                semanticLabel:
                    'Nusuk Codes Hub showing its code browser and winners banner',
              ),
            ),
          ),
        ),
      ),
    );
    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Independent side project',
          style: text.labelLarge?.copyWith(color: accent),
        ),
        const SizedBox(height: 8),
        Text('Nusuk Codes Hub', style: text.headlineMedium),
        const SizedBox(height: 12),
        Text(
          'I built a community tool to browse Nusuk Challenge codes, '
          'keep track of codes tried, and find published winner announcements.',
          style: text.bodyLarge?.copyWith(color: muted),
        ),
        const SizedBox(height: 10),
        Text(
          'A Python pipeline validates and deduplicates community data for the '
          'React and TypeScript site, which serves static snapshots and saves '
          'progress in the browser.',
          style: text.bodyMedium?.copyWith(color: muted),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 28,
          runSpacing: 12,
          children: [
            _Metric(
              value: '13K+',
              label: 'community codes cataloged',
              accent: accent,
            ),
            _Metric(
              value: '4',
              label: 'languages, including Arabic and Urdu RTL',
              accent: accent,
            ),
          ],
        ),
        const SizedBox(height: 20),
        Link(
          uri: _projectUri,
          target: LinkTarget.blank,
          builder: (context, followLink) => FilledButton.icon(
            onPressed: followLink,
            icon: const Icon(Icons.open_in_new, size: 18),
            label: const Text('Visit Nusuk Codes Hub'),
            style: FilledButton.styleFrom(
              backgroundColor: accent,
              foregroundColor: isDark ? const Color(0xFF0B3027) : Colors.white,
              minimumSize: const Size(0, 48),
            ),
          ),
        ),
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 880;
        final inset = wide ? AppTheme.spaceXl : AppTheme.spaceMd;
        final framedPreview = DecoratedBox(
          decoration: BoxDecoration(
            color: accent.withValues(alpha: isDark ? 0.08 : 0.07),
            borderRadius: BorderRadius.circular(16),
          ),
          child: preview,
        );
        return Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: EdgeInsets.all(inset),
            child: wide
                ? Row(
                    children: [
                      Expanded(child: details),
                      SizedBox(width: inset),
                      Expanded(child: framedPreview),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      details,
                      SizedBox(height: AppTheme.spaceLg),
                      framedPreview,
                    ],
                  ),
          ),
        );
      },
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.value,
    required this.label,
    required this.accent,
  });

  final String value;
  final String label;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(value, style: text.headlineSmall?.copyWith(color: accent)),
        Text(
          label,
          style: text.bodySmall?.copyWith(
            color: AppColors.secondaryText(context),
          ),
        ),
      ],
    );
  }
}
