import 'package:flutter/material.dart';

import '../../core/models/event_item.dart';
import '../../core/state/app_state.dart';
import '../../core/theme/app_metrics.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/app_date_format.dart';
import '../../core/widgets/app_text_field.dart';
import '../../core/widgets/header_icon_button.dart';
import '../../core/widgets/primary_button.dart';
import 'widgets/category_chips.dart';
import 'widgets/event_hero_card.dart';
import 'widgets/labeled_field.dart';

/// "Edit event" screen, the assignment's third page.
///
/// Everything the frame shows is here: the artwork card, the scrolling
/// category chips, the Title and Description fields, the Event Date and Event
/// Time rows and the Update button. Date and time rows open real pickers so
/// the screen does more than draw itself.
class EventEditPage extends StatefulWidget {
  const EventEditPage({super.key, required this.event});

  static const String routeName = '/event-edit';

  final EventItem event;

  @override
  State<EventEditPage> createState() => _EventEditPageState();
}

class _EventEditPageState extends State<EventEditPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _description;
  late String _category;
  late DateTime _date;
  late TimeOfDay _time;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.event.title);
    _description = TextEditingController(text: widget.event.description);
    _category = widget.event.category;
    _date = widget.event.date;
    _time = _parseTime(widget.event.time);
  }

  static TimeOfDay _parseTime(String value) {
    final match =
        RegExp(r'(\d{1,2}):(\d{2})\s*(AM|PM)').firstMatch(value.toUpperCase());
    if (match == null) return const TimeOfDay(hour: 23, minute: 22);
    var hour = int.parse(match.group(1)!);
    final minute = int.parse(match.group(2)!);
    final suffix = match.group(3)!;
    if (suffix == 'PM' && hour != 12) hour += 12;
    if (suffix == 'AM' && hour == 12) hour = 0;
    return TimeOfDay(hour: hour, minute: minute);
  }

  String get _formattedTime {
    final now = DateTime(2026, 1, 1, _time.hour, _time.minute);
    return AppDateFormat.time(now);
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(context: context, initialTime: _time);
    if (picked != null) setState(() => _time = picked);
  }

  void _save() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final state = AppScope.of(context);
    state.updateEvent(
      widget.event.copyWith(
        title: _title.text.trim(),
        description: _description.text.trim(),
        category: _category,
        date: _date,
        time: _formattedTime,
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(state.strings['saved'])),
    );
    Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;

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
                        strings['editTitle'],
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
                ],
              ),
            ),
            const SizedBox(height: 17),
            Expanded(
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppMetrics.pagePadding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      EventHeroCard(asset: widget.event.heroAsset),
                      const SizedBox(height: 17),
                      CategoryChips(
                        selected: _category,
                        onSelected: (value) =>
                            setState(() => _category = value),
                      ),
                      const SizedBox(height: 18),
                      LabeledField(
                        label: strings['title'],
                        child: AppTextField(
                          controller: _title,
                          hint: strings['title'],
                          textCapitalization: TextCapitalization.sentences,
                          textInputAction: TextInputAction.next,
                          validator: (value) => (value ?? '').trim().isEmpty
                              ? strings['requiredField']
                              : null,
                        ),
                      ),
                      const SizedBox(height: AppMetrics.sectionGap),
                      LabeledField(
                        label: strings['description'],
                        child: AppTextField(
                          controller: _description,
                          hint: strings['description'],
                          height: AppMetrics.descriptionFieldHeight,
                          textCapitalization: TextCapitalization.sentences,
                          validator: (value) => (value ?? '').trim().isEmpty
                              ? strings['requiredField']
                              : null,
                        ),
                      ),
                      const SizedBox(height: AppMetrics.sectionGap),
                      InfoRow(
                        icon: Icons.calendar_month_outlined,
                        label: strings['eventDate'],
                        value: AppDateFormat.date(_date),
                        onTap: _pickDate,
                      ),
                      const SizedBox(height: 18),
                      InfoRow(
                        icon: Icons.access_time_rounded,
                        label: strings['eventTime'],
                        value: _formattedTime,
                        onTap: _pickTime,
                      ),
                      const SizedBox(height: 34),
                      PrimaryButton(
                        label: strings['updateEvent'],
                        onPressed: _save,
                      ),
                      const SizedBox(height: 27),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
