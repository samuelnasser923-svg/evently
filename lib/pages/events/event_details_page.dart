import 'package:flutter/material.dart';

import '../../core/models/event_item.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_metrics.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/app_date_format.dart';
import '../../core/widgets/header_icon_button.dart';
import 'event_edit_page.dart';
import 'widgets/event_hero_card.dart';

/// "Event details" screen. It is the screen the edit page saves back into and
/// the way into the edit page, so the pencil in the header opens EventEdit.
class EventDetailsPage extends StatelessWidget {
  const EventDetailsPage({super.key, required this.event});

  static const String routeName = '/event-details';

  final EventItem event;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final strings = state.strings;
    final palette = AppPalette.of(context);

    // Read the live copy so edits made on the edit page show up here.
    final live = state.events.firstWhere(
      (item) => item.id == event.id,
      orElse: () => event,
    );

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: AppMetrics.headerTopGap),
            SizedBox(
              height: AppMetrics.headerButtonSize,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Center(
                      child: Text(
                        strings['detailsTitle'],
                        style: AppTextStyles.appBarTitleStyle(context),
                      ),
                  ),
                  PositionedDirectional(
                    start: AppMetrics.pagePadding,
                    child: HeaderIconButton(
                      icon: Icons.chevron_left,
                      tooltip: 'Back',
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                  ),
                  PositionedDirectional(
                    end: AppMetrics.pagePadding,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        HeaderIconButton(
                          icon: Icons.edit_outlined,
                          tooltip: strings['editTitle'],
                          iconColor: palette.accent,
                          borderColor: palette.accent,
                          onPressed: () {
                            state.selectEvent(live.id);
                            Navigator.of(context)
                                .pushNamed(EventEditPage.routeName);
                          },
                        ),
                        const SizedBox(width: 10),
                        HeaderIconButton(
                          icon: Icons.delete_outline_rounded,
                          tooltip: strings['deleteEvent'],
                          iconColor: palette.danger,
                          borderColor: palette.danger,
                          onPressed: () => _confirmDelete(context, state, live),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 17),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppMetrics.pagePadding,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    EventHeroCard(asset: live.heroAsset),
                    const SizedBox(height: 23),
                    Text(
                      live.title,
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontFamily,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        height: 1.35,
                        color: palette.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 18),
                    _DateCard(date: live.date, time: live.time),
                    const SizedBox(height: 18),
                    Text(
                      strings['description'],
                      style: AppTextStyles.labelStyle(context),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: palette.surface,
                        borderRadius:
                            BorderRadius.circular(AppMetrics.cardRadius),
                        border: Border.all(color: palette.border),
                      ),
                      child: Text(
                        live.description,
                        style: AppTextStyles.bodyStyle(context),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    AppState state,
    EventItem item,
  ) async {
    final strings = state.strings;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(strings['deleteEvent']),
        content: Text(item.title),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(strings['skip']),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(strings['deleteEvent']),
          ),
        ],
      ),
    );
    if (confirmed ?? false) {
      state.deleteEvent(item.id);
      if (context.mounted) Navigator.of(context).maybePop();
    }
  }
}

class _DateCard extends StatelessWidget {
  const _DateCard({required this.date, required this.time});

  final DateTime date;
  final String time;

  @override
  Widget build(BuildContext context) {
    final palette = AppPalette.of(context);
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(AppMetrics.cardRadius),
        border: Border.all(color: palette.border),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: palette.accent.withValues(alpha: 0.6)),
            ),
            child: Icon(
              Icons.calendar_month_outlined,
              size: 18,
              color: palette.accent,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppDateFormat.shortDate(date),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: palette.accent,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  time,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: AppTextStyles.fontFamily,
                    fontSize: 13,
                    color: palette.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
