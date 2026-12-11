/// Layout numbers measured off the 375 x 812 Figma frames.
///
/// Every value here was read from the design frames by scanning the exported
/// screenshots for element bounds (see README.md, "Measured layout"), so the
/// spacing in the app is the design's spacing and not a guess.
class AppMetrics {
  const AppMetrics._();

  /// Design frame width. All horizontal measurements are relative to this.
  static const double frameWidth = 375;
  static const double frameHeight = 812;

  /// Page gutter: every field and button is 343 wide on a 375 frame.
  static const double pagePadding = 16;

  // --- Fields -------------------------------------------------------------
  static const double fieldHeight = 48;
  static const double fieldRadius = 14;
  static const double fieldBorderWidth = 1;

  /// Vertical gap between stacked fields (login: 233 -> 250, register 16-17).
  static const double fieldGap = 16;

  /// Bottom of a section label to the top of its field (391 -> 401).
  static const double labelGap = 10;

  /// Bottom of a field to the next section label (448 -> 466).
  static const double sectionGap = 18;

  // --- Buttons ------------------------------------------------------------
  static const double buttonHeight = 48;
  static const double buttonRadius = 12;

  // --- Cards --------------------------------------------------------------
  /// Event hero card and description card corners.
  static const double cardRadius = 20;

  /// Hero card on the event pages: 343 x 193 (frame y 112 -> 304).
  static const double heroHeight = 193;

  /// Multi-line description field on the event edit page (y 489 -> 667).
  static const double descriptionFieldHeight = 179;

  // --- Header -------------------------------------------------------------
  /// Back / edit / delete pill buttons in the app bar row (32 x 32).
  static const double headerButtonSize = 32;
  static const double headerRadius = 10;

  /// Frame y 64 -> 95: header row sits 34 below the status bar.
  static const double headerTopGap = 34;

  // --- Onboarding ---------------------------------------------------------
  /// Illustration band on onboarding slide 1 (frame y 123 -> 447).
  static const double onboardingArtMaxHeight = 325;
  static const double onboardingArtTopGap = 33;
  static const double onboardingTitleGap = 40;

  // --- Chips --------------------------------------------------------------
  static const double chipHeight = 40;
  static const double chipGap = 12;

  // --- Misc ---------------------------------------------------------------
  static const double bottomGap = 16;
  static const double dotSize = 8;
  static const double activeDotWidth = 24;
  static const double dotGap = 8;
}
