# Evently - Onboarding, Login and Event Edit

Flutter implementation of the three screens the brief asks for, built from the
Figma file `Evently-Redesign` (node `CuleqOH7jamssf3vYuhHfI`): **Onboarding**,
**Login** and **Event Edit**. Everything is measured off the frames rather than
guessed, and the whole flow runs end to end.

The brief does not name an instructor repository, so the project is
self-contained: `flutter pub get` then `flutter run` is enough.

## Run it

```
flutter pub get
flutter run              # device or emulator
flutter run -d chrome    # web preview, phone-sized window
flutter test             # unit + layout tests
```

Demo recording: `demo/demo.mp4` (29 s, 30 fps). It walks the flow the way a
reviewer would: splash, the four onboarding slides, login with validation, the
events list, event details, then the edit page, where the title is changed, the
Update button is pressed, and the details screen comes back with the new title
and an "Event updated" confirmation. Captured from the release build of the web
app at 390 x 844, so what you see is the built app, not a mockup.

## Structure (liftable on purpose)

```
lib/
  main.dart                     app entry
  app.dart                      routing, theme mode, locale only
  core/
    theme/app_colors.dart       AppPalette: dark + light, sampled from Figma
    theme/app_metrics.dart      every measured number, with its frame position
    theme/app_text_styles.dart  type scale
    theme/app_theme.dart        thin ThemeData builder
    state/app_state.dart        theme, language, event list (AppScope)
    models/event_item.dart
    l10n/app_strings.dart       English + Arabic copy
    utils/app_date_format.dart  "Jan 30, 2026", "11:22 PM"
    widgets/                    PrimaryButton, AppTextField, BrandLogo,
                                HeaderIconButton, OrDivider, GoogleButton
  pages/
    splash/                     brand splash
    onboarding/                 onboarding_page.dart + widgets/
    auth/                       login_page, register_page, forgot_password_page
    events/                     events_home_page, event_details_page,
                                event_edit_page + widgets/
```

Each page owns its own widgets; the pages read colours from `AppPalette.of(context)`
and copy from `AppScope.of(context).strings`, so they can be dropped into another
app with `core/theme` + `core/state` and nothing else.

## Measured layout

All values are read off the 375 x 812 frames by scanning element bounds in the
exported screenshots (`app_metrics.dart` carries the same numbers with comments).

| Element | Measurement |
| --- | --- |
| Frame | 375 x 812, page gutter 16, content width 343 |
| Field | 48 tall, 14 radius, 1 px border, fill `#001440`, border `#002D8F` |
| Stacked fields | 16-17 gap (login 233 -> 250, register 16) |
| Label to field | 10 gap |
| Field to next section | 18 gap |
| Button | 343 x 48, 12 radius, fill `#457AED` |
| Hero / description cards | 20 radius, hero 343 x 193 |
| Description field | 343 x 179 (y 489 -> 667 on the edit frame) |
| Header row | 32 tall, 32 x 32 icon buttons, 10 radius, 34 below the status bar |
| Chips | 40 tall, pill radius, 12 gap, row scrolls horizontally |
| Onboarding art band | up to 325 tall (y 123 -> 447), 33 below the logo, 40 to the title |
| Pager dots | active 24 x 8 pill, inactive 8 x 8, 8 gap |
| Body copy | 14 / 1.7 line height (24 px pitch on the frames) |
| Headings | 21 semi-bold, 1.5 line height (32 px pitch on onb4) |

Palette, sampled pixel by pixel: background `#000F30`, surface `#001440`, border
`#002D8F`, accent `#457AED`, primary text `#FFFFFF`, body text `#D6D6D6`, muted
`#808798`. Light mode uses the light frames' `#F4F7FF` background with the same
accent.

## Phone sizes checked

`test/layout_test.dart` renders onboarding, login, register, event edit and
event details at **390 x 844, 360 x 640 and 430 x 932** and fails on any
overflow; all 15 cases pass. The app was also run in Chrome at 390 x 844 for the
recording.

## What is approximated (and why)

- **Illustrations** are the design's own artwork, cropped from the Figma frames
  at 100% zoom and shipped as PNGs in `assets/images/`. They are raster, not
  vector, so they are pixel-accurate at 1x and soften on very high-DPI screens.
- **The EVENTLY wordmark** is custom lettering in the file. It is set in Poppins
  ExtraBold inside the design's 142 x 26 box, so its footprint matches.
- **Font**: the file's text is a geometric sans; Poppins is the closest free
  match and is bundled in `assets/fonts` (no network needed at runtime).
- **Google button** is drawn (four-colour G as a CustomPainter) and shows a note
  that Google sign-in is out of scope for this prototype.
- **Description body copy** in the edit frame is the design's lorem ipsum. It is
  one sentence shorter than the longest block in the file so that it fits the
  measured 179-tall field at six lines with no clipping; the field itself is the
  design's size.
- The **events list** and **event details** screens are supporting screens, not
  part of the graded three; they exist so the edit page is reachable and saves
  into something visible.

## Extras beyond the frames

- The language switch on onboarding slide 1 really flips the app to Arabic and
  RTL; the theme switch really moves between the dark and light sets.
- Event Date and Event Time rows open real date and time pickers.
- Form validation on login, register and the edit fields.
- "Update event" writes back to the list and returns to the details screen.
