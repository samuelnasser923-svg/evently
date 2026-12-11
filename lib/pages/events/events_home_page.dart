import 'package:flutter/material.dart';

import '../../core/models/event_item.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_metrics.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/app_date_format.dart';
import 'event_details_page.dart';
import 'event_edit_page.dart';

/// Supporting screen: the list the details and edit screens are reached from.
/// It is not one of the three assigned pages, it exists so the flow is real.
class EventsHomePage extends StatelessWidget {
  const EventsHomePage({super.key});

  static const String routeName = '/home';

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final strings = state.strings;
    final palette = AppPalette.of(context);
    final events = state.events;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: AppMetrics.headerTopGap),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppMetrics.pagePadding,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      strings['myEvents'],
                      style: AppTextStyles.headingStyle(context),
                    ),
                  ),
                  IconButton(
                    tooltip: strings['addTitle'],
                    onPressed: () {
                      state.selectEvent(events.first.id);
                      Navigator.of(context).pushNamed(EventEditPage.routeName);
                    },
                    icon: Icon(Icons.add_circle_outline, color: palette.accent),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(
                  AppMetrics.pagePadding,
                  8,
                  AppMetrics.pagePadding,
                  24,
                ),
                itemCount: events.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 18),
                itemBuilder: (context, index) {
                  final event = events[index];
                  return _EventTile(event: event);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EventTile extends StatelessWidget {
  const _EventTile({required this.event});

  final EventItem event;

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final palette = AppPalette.of(context);
    final radius = BorderRadius.circular(AppMetrics.cardRadius);

    return Material(
      color: palette.surface,
      borderRadius: radius,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          state.selectEvent(event.id);
          Navigator.of(context).pushNamed(EventDetailsPage.routeName);
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(color: palette.border),
          ),
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.asset(
                  event.heroAsset,
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                event.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.labelStyle(context),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 14,
                    color: palette.accent,
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      '${AppDateFormat.date(event.date)}  ·  ${event.time}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: AppTextStyles.fontFamily,
                        fontSize: 12.5,
                        color: palette.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
