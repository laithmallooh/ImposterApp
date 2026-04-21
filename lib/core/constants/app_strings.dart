/// All Arabic text strings for the app.
/// Prepared for easy future i18n / English support.
class AppStrings {
  AppStrings._();

  // ── App ───────────────────────────────────────────────────────
  static const String appName = 'المحتال';
  static const String appTagline = 'لعبة الحفلات الأكثر إثارة!';

  // ── Home Screen ───────────────────────────────────────────────
  static const String startGame = 'ابدأ اللعبة';
  static const String manageDatabase = 'إدارة المحتوى';
  static const String settingsTitle = 'الإعدادات';
  static const String howToPlay = 'كيف تلعب؟';
  static const String gamesPlayed = 'عدد الألعاب';
  static const String game = 'لعبة';

  // ── Setup Screen ──────────────────────────────────────────────
  static const String gameSetup = 'إعداد اللعبة';
  static const String selectPlayerCount = 'اختر عدد اللاعبين';
  static const String players = 'لاعبين';
  static const String player = 'لاعب';
  static const String selectType = 'اختر النوع';
  static const String words = 'كلمات';
  static const String images = 'صور';
  static const String selectCategory = 'اختر التصنيف';
  static const String noCategory = 'بدون تصنيف';
  static const String noCategoryDesc = 'اختيار عشوائي من كل الأصناف';
  static const String selectTimer = 'مدة النقاش';
  static const String oneMinute = 'دقيقة واحدة';
  static const String threeMinutes = '٣ دقائق';
  static const String fiveMinutes = '٥ دقائق';
  static const String customTimer = 'مخصص';
  static const String enterDuration = 'أدخل المدة (بالثواني)';
  static const String startNow = 'ابدأ الآن!';

  // ── Reveal Screen ─────────────────────────────────────────────
  static const String secretReveal = 'الكشف السري';
  static const String playerTurn = 'اللاعب';
  static const String tapToReveal = 'اضغط للكشف';
  static const String youAreImposter = 'أنت المحتال!';
  static const String yourWord = 'كلمتك السرية';
  static const String yourImage = 'صورتك السرية';
  static const String tapToHide = 'اضغط للإخفاء';
  static const String nextPlayer = 'اللاعب التالي';
  static const String passPhone = 'مرر الهاتف للاعب التالي';
  static const String allDone = 'الجميع رأى كلمته!';
  static const String startDiscussion = 'ابدأ النقاش';
  static const String imposterWarning =
      'لا تُظهر ما على الشاشة لأحد!';

  // ── Timer Screen ──────────────────────────────────────────────
  static const String discussion = 'وقت النقاش';
  static const String discussionHint =
      'ناقش مع المجموعة من هو المحتال!';
  static const String timeUp = 'انتهى الوقت!';
  static const String goToVoting = 'التصويت';
  static const String skipTimer = 'تخطي';

  // ── Voting Screen ─────────────────────────────────────────────
  static const String voting = 'التصويت';
  static const String votingHint = 'من تظن أنه المحتال؟';
  static const String selectSuspect = 'اختر المشتبه به';
  static const String confirmVote = 'تأكيد التصويت';
  static const String votes = 'أصوات';
  static const String revealResult = 'اكشف النتيجة';

  // ── Results Screen ────────────────────────────────────────────
  static const String result = 'النتيجة';
  static const String imposterWas = 'المحتال كان';
  static const String secretWas = 'الكلمة السرية كانت';
  static const String secretImageWas = 'الصورة السرية كانت';
  static const String playersWin = 'فاز اللاعبون!';
  static const String imposterWins = 'فاز المحتال!';
  static const String playAgain = 'العب مجدداً';
  static const String backHome = 'الرئيسية';

  // ── Database Screen ───────────────────────────────────────────
  static const String manageContent = 'إدارة المحتوى';
  static const String categories = 'التصنيفات';
  static const String addCategory = 'إضافة تصنيف';
  static const String editCategory = 'تعديل التصنيف';
  static const String deleteCategory = 'حذف التصنيف';
  static const String addWord = 'إضافة كلمة';
  static const String addImage = 'إضافة صورة';
  static const String wordsList = 'قائمة الكلمات';
  static const String imagesList = 'قائمة الصور';
  static const String enterWord = 'أدخل الكلمة';
  static const String categoryName = 'اسم التصنيف';
  static const String save = 'حفظ';
  static const String cancel = 'إلغاء';
  static const String delete = 'حذف';
  static const String edit = 'تعديل';
  static const String confirmDelete = 'هل أنت متأكد من الحذف؟';
  static const String deleteConfirmMsg =
      'سيتم حذف هذا العنصر نهائياً';
  static const String noWordsYet = 'لا توجد كلمات بعد';
  static const String noImagesYet = 'لا توجد صور بعد';
  static const String addFromGallery = 'اختر من المعرض';
  static const String wordAdded = 'تمت إضافة الكلمة';
  static const String imageAdded = 'تمت إضافة الصورة';
  static const String deleted = 'تم الحذف';
  static const String builtIn = 'مدمج';
  static const String custom = 'مخصص';

  // ── Settings Screen ───────────────────────────────────────────
  static const String sound = 'الأصوات';
  static const String haptics = 'الاهتزاز';
  static const String language = 'اللغة';
  static const String arabic = 'العربية';
  static const String english = 'الإنجليزية';
  static const String resetStats = 'إعادة تعيين الإحصائيات';
  static const String resetStatsConfirm =
      'هل تريد إعادة تعيين كل الإحصائيات؟';
  static const String statistics = 'الإحصائيات';
  static const String totalGames = 'إجمالي الألعاب';
  static const String version = 'الإصدار';

  // ── How To Play ───────────────────────────────────────────────
  static const String howToPlayTitle = 'كيف تلعب المحتال؟';
  static const String step1Title = 'إعداد اللعبة';
  static const String step1Desc =
      'اختر عدد اللاعبين، النوع (كلمات أو صور) والتصنيف';
  static const String step2Title = 'الكشف السري';
  static const String step2Desc =
      'كل لاعب يرى كلمته بسرية. المحتال يرى "أنت المحتال" بدلاً من الكلمة';
  static const String step3Title = 'النقاش';
  static const String step3Desc =
      'ناقش مع المجموعة من هو المحتال خلال الوقت المحدد';
  static const String step4Title = 'التصويت';
  static const String step4Desc =
      'صوّت لمن تظنه المحتال. من يحصل على أكثر الأصوات يُكشف';
  static const String step5Title = 'النتيجة';
  static const String step5Desc =
      'يتم الكشف عن هوية المحتال والكلمة السرية';

  // ── Categories ────────────────────────────────────────────────
  static const String catAnimals = 'حيوانات';
  static const String catFood = 'طعام';
  static const String catCountries = 'دول';
  static const String catJobs = 'مهن';
  static const String catSports = 'رياضة';
  static const String catMovies = 'أفلام';
  static const String catFamousPeople = 'مشاهير';
  static const String catObjects = 'أشياء';
  static const String catFlags = 'أعلام';
  static const String catLogos = 'شعارات';
  static const String catFruits = 'فواكه';

  // ── Errors ────────────────────────────────────────────────────
  static const String errorNotEnoughWords =
      'لا توجد كلمات كافية في هذا التصنيف';
  static const String errorNotEnoughImages =
      'لا توجد صور كافية في هذا التصنيف';
  static const String ok = 'حسناً';
}
