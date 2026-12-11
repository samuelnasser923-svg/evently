/// All copy in the app, in the design's English and in Arabic, because the
/// onboarding screen's language switch is a real switch.
class AppStrings {
  const AppStrings._(this._values);

  final Map<String, String> _values;

  String operator [](String key) => _values[key] ?? key;

  String get code => _values['code']!;

  static const AppStrings en = AppStrings._(_en);
  static const AppStrings ar = AppStrings._(_ar);

  /// Every copy key, used by the test that keeps both languages in step.
  static Iterable<String> get keys => _en.keys;

  static AppStrings of(String languageCode) =>
      languageCode == 'ar' ? ar : en;

  static const Map<String, String> _en = {
    'code': 'en',
    'appName': 'EVENTLY',
    // Onboarding
    'onbTitle1': 'Personalize Your Experience',
    'onbBody1':
        'Choose your preferred theme and language to get started with a comfortable, tailored experience that suits your style.',
    'onbTitle2': 'Find Events That Inspire You',
    'onbBody2':
        "Dive into a world of events crafted to fit your unique interests. Whether you're into live music, art workshops, professional networking, or simply discovering new experiences, we have something for everyone. Our curated recommendations will help you explore, connect, and make the most of every opportunity around you.",
    'onbTitle3': 'Effortless Event Planning',
    'onbBody3':
        "Take the hassle out of organizing events with our all-in-one planning tools. From setting up invites and managing RSVPs to scheduling reminders and coordinating details, we've got you covered. Plan with ease and focus on what matters – creating an unforgettable experience for you and your guests.",
    'onbTitle4': 'Connect with Friends & Share Moments',
    'onbBody4':
        'Make every event memorable by sharing the experience with others. Our platform lets you invite friends, keep everyone in the loop, and celebrate moments together. Capture and share the excitement with your network, so you can relive the highlights and cherish the memories.',
    'skip': 'Skip',
    'next': 'Next',
    'letsStart': "Let's start",
    'getStarted': 'Get started',
    'language': 'Language',
    'theme': 'Theme',
    'english': 'English',
    'arabic': 'Arabic',
    // Auth
    'loginTitle': 'Login to your account',
    'registerTitle': 'Create your account',
    'emailHint': 'Enter your email',
    'passwordHint': 'Enter your password',
    'nameHint': 'Enter your name',
    'confirmPasswordHint': 'Confirm your password',
    'forgetPassword': 'Forget Password?',
    'login': 'Login',
    'signup': 'Signup',
    'noAccount': "Don't have an account ?",
    'signUp': 'Sign up',
    'haveAccount': 'Already have an account?',
    'or': 'Or',
    'loginWithGoogle': 'Login with Google',
    'signUpWithGoogle': 'Sign up with Google',
    'forgotTitle': 'Forgot Password',
    'resetPassword': 'Reset password',
    'resetSent': 'A reset link is on its way to your inbox.',
    // Events
    'myEvents': 'My events',
    'upcoming': 'Upcoming',
    'detailsTitle': 'Event details',
    'editTitle': 'Edit event',
    'addTitle': 'Add event',
    'description': 'Description',
    'eventDate': 'Event Date',
    'eventTime': 'Event Time',
    'title': 'Title',
    'updateEvent': 'Update event',
    'deleteEvent': 'Delete event',
    'saved': 'Event updated',
    'chipBook': 'Book club',
    'chipSport': 'Sport',
    'chipBirthday': 'Birthday',
    'chipMusic': 'Music',
    'chipArt': 'Art',
    // Validation
    'requiredField': 'This field is required',
    'emailInvalid': 'Enter a valid email address',
    'passwordShort': 'Use at least 6 characters',
    'passwordMismatch': 'Passwords do not match',
    'signedIn': 'Welcome back',
    'googleSoon': 'Google sign-in is not part of this prototype.',
  };

  static const Map<String, String> _ar = {
    'code': 'ar',
    'appName': 'EVENTLY',
    'onbTitle1': 'خصّص تجربتك',
    'onbBody1':
        'اختر المظهر واللغة اللي تناسبك، وابدأ تجربة مريحة على ذوقك من أول لحظة.',
    'onbTitle2': 'اكتشف أحداث تلهمك',
    'onbBody2':
        'ادخل عالم مليان أحداث على مقاس اهتماماتك. حفلات مباشرة، ورش فنية، لقاءات مهنية، أو تجارب جديدة خالص — فيه حاجة لكل حد. ترشيحاتنا المختارة هتساعدك تكتشف وتتواصل وتستفيد من كل فرصة حواليك.',
    'onbTitle3': 'تنظيم أحداث بسهولة',
    'onbBody3':
        'شيل عنك تعب تنظيم الأحداث بأدوات تخطيط متكاملة. من الدعوات وإدارة التأكيدات لحد التذكيرات وتنسيق التفاصيل، إحنا معاك. خطط براحتك وركّز على اللي يهم: تجربة تفضل في الذاكرة ليك ولضيوفك.',
    'onbTitle4': 'تواصل مع أصدقائك وشارك اللحظات',
    'onbBody4':
        'خلي كل حدث ذكرى بمشاركته مع غيرك. التطبيق يخليك تعزم أصحابك، وتسيب الكل في الصورة، وتحتفلوا مع بعض. صوّر وشارك الحماس مع دايرتك، وافتكر أحلى اللحظات.',
    'skip': 'تخطي',
    'next': 'التالي',
    'letsStart': 'يلا نبدأ',
    'getStarted': 'ابدأ الآن',
    'language': 'اللغة',
    'theme': 'المظهر',
    'english': 'English',
    'arabic': 'العربية',
    'loginTitle': 'تسجيل الدخول لحسابك',
    'registerTitle': 'أنشئ حسابك',
    'emailHint': 'أدخل بريدك الإلكتروني',
    'passwordHint': 'أدخل كلمة المرور',
    'nameHint': 'أدخل اسمك',
    'confirmPasswordHint': 'أكّد كلمة المرور',
    'forgetPassword': 'نسيت كلمة المرور؟',
    'login': 'تسجيل الدخول',
    'signup': 'إنشاء حساب',
    'noAccount': 'ليس لديك حساب؟',
    'signUp': 'إنشاء الحساب',
    'haveAccount': 'لديك حساب بالفعل؟',
    'or': 'أو',
    'loginWithGoogle': 'الدخول بحساب Google',
    'signUpWithGoogle': 'التسجيل بحساب Google',
    'forgotTitle': 'نسيت كلمة المرور',
    'resetPassword': 'إعادة تعيين كلمة المرور',
    'resetSent': 'بعتنالك رابط إعادة التعيين على بريدك.',
    'myEvents': 'أحداثي',
    'upcoming': 'القادمة',
    'detailsTitle': 'تفاصيل الحدث',
    'editTitle': 'تعديل الحدث',
    'addTitle': 'إضافة حدث',
    'description': 'الوصف',
    'eventDate': 'تاريخ الحدث',
    'eventTime': 'وقت الحدث',
    'title': 'العنوان',
    'updateEvent': 'تحديث الحدث',
    'deleteEvent': 'حذف الحدث',
    'saved': 'تم تحديث الحدث',
    'chipBook': 'نادي كتاب',
    'chipSport': 'رياضة',
    'chipBirthday': 'عيد ميلاد',
    'chipMusic': 'موسيقى',
    'chipArt': 'فن',
    'requiredField': 'الحقل ده مطلوب',
    'emailInvalid': 'أدخل بريد إلكتروني صحيح',
    'passwordShort': 'استخدم ٦ حروف على الأقل',
    'passwordMismatch': 'كلمتا المرور غير متطابقتين',
    'signedIn': 'أهلاً بيك تاني',
    'googleSoon': 'الدخول بحساب Google مش جزء من النموذج ده.',
  };
}
