// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Najm Elgadra';

  @override
  String get back => 'رجوع';

  @override
  String get inboxTitle => 'الرسائل والتعاميم';

  @override
  String get circularPrefix => 'تعميم:';

  @override
  String get splashBrand => 'NAJM';

  @override
  String get splashCompany => 'نجم الغدراء للمقاولات';

  @override
  String get loginWelcome => 'أهلًا بك في\nتطبيق حضوري';

  @override
  String get loginSubtitle => 'سجّل حضورك وانصرافك من موقع العمل';

  @override
  String get loginUserLabel => 'اسم المستخدم أو كود الموظف';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get loginOwnerNote => 'الحساب ينشئه مالك النظام';

  @override
  String get forgotPasswordLink => 'نسيت كلمة المرور؟';

  @override
  String get loginButton => 'دخول';

  @override
  String get loginPlatforms => 'Android • iOS • المتصفح — بنفس الحساب';

  @override
  String get forgotTitle => 'نسيت كلمة المرور؟';

  @override
  String get forgotSubtitle =>
      'أدخل بياناتك وسيصل طلب إعادة التعيين لمالك النظام';

  @override
  String get employeeCode => 'كود الموظف';

  @override
  String get nationalId => 'رقم الهوية';

  @override
  String get nationalIdHint => 'أدخل رقم الهوية';

  @override
  String get forgotNote =>
      'كلمات المرور ينشئها ويغيّرها مالك النظام فقط، حفاظًا على أمان الحسابات.';

  @override
  String get sendRequest => 'إرسال الطلب';

  @override
  String get backToLogin => 'رجوع لتسجيل الدخول';

  @override
  String get requestSentTitle => 'تم إرسال طلبك';

  @override
  String get forgotSentSubtitle => 'سيتواصل معك مالك النظام بكلمة مرور جديدة';

  @override
  String get requestNumber => 'رقم الطلب';

  @override
  String get sentTo => 'أُرسل إلى';

  @override
  String get systemOwner => 'مالك النظام';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navRecord => 'سجلّي';

  @override
  String get navPunch => 'بصمة';

  @override
  String get navRequests => 'طلباتي';

  @override
  String get navProfile => 'حسابي';

  @override
  String get navTeam => 'فريقي';

  @override
  String get navRental => 'الإيجارات';

  @override
  String get greetingEvening => 'مساء الخير';

  @override
  String get thisWeek => 'هذا الأسبوع';

  @override
  String get myScheduleLink => 'جدولي ←';

  @override
  String get services => 'الخدمات';

  @override
  String get punchIn => 'تسجيل الحضور';

  @override
  String get punchOut => 'تسجيل الانصراف';

  @override
  String get insidePunchWindow => 'داخل نافذة البصمة';

  @override
  String punchedInAt(Object time) {
    return 'حضرت $time';
  }

  @override
  String get nowLabel => 'الوقت الآن ';

  @override
  String get graceLeftLabel => ' — باقي على نهاية السماح ';

  @override
  String get workDurationLabel => 'مدة العمل ';

  @override
  String get expectedOutLabel => ' — الانصراف المتوقع ';

  @override
  String get tileRecord => 'سجلّي';

  @override
  String get tileRecordSub => 'حضوري يومًا بيوم';

  @override
  String get tileSchedule => 'جدولي';

  @override
  String get tileScheduleSub => 'الوردية الأسبوعية';

  @override
  String get tileRequests => 'طلباتي';

  @override
  String get tileRequestsSub => 'إجازة، تصحيح بصمة';

  @override
  String get tileProfile => 'بياناتي';

  @override
  String get tileProfileSub => 'للاطلاع فقط';

  @override
  String get tileInbox => 'الرسائل';

  @override
  String get tileInboxSub => 'إنذارات وخطابات وتكليفات';

  @override
  String mySitesCount(Object count) {
    return 'مواقعي: $count';
  }

  @override
  String get recenter => 'إعادة تحديد الموقع';

  @override
  String get locating => 'جارٍ تحديد موقعك…';

  @override
  String get locatingHint => 'يُقرأ الموقع الآن فقط، بدون تتبع';

  @override
  String insideSite(Object site) {
    return 'داخل نطاق $site';
  }

  @override
  String get autoPickedSite => 'تم اختيار الموقع تلقائيًا من مواقعك';

  @override
  String get outsideSites => 'أنت خارج نطاق مواقعك';

  @override
  String nearestSite(Object range, Object site) {
    return 'أقرب موقع: $site — النطاق $range';
  }

  @override
  String get freePunchLocating => 'بصمة حرة — جارٍ تحديد مكانك…';

  @override
  String get freePunchOk => 'بصمة حرة — مسموح لك من أي مكان';

  @override
  String get freeDistance => 'حر';

  @override
  String get checkActive => 'موظف نشط';

  @override
  String get checkNotOnLeave => 'ليس في إجازة';

  @override
  String get checkShiftToday => 'وردية اليوم 8 م';

  @override
  String get checkInWindow => 'داخل نافذة البصمة';

  @override
  String get checkInRange => 'داخل نطاق الموقع';

  @override
  String get checkNotDuplicate => 'غير مكرر';

  @override
  String get askEngineer => 'لا أستطيع التسجيل؟ اطلب من المهندس';

  @override
  String get askEngineerSent =>
      'أُرسل تنبيه لمهندس الموقع م. خالد منصور ليسجلك يدويًا';

  @override
  String get punchedInTitle => 'تم تسجيل الحضور';

  @override
  String get punchedOutTitle => 'تم تسجيل الانصراف';

  @override
  String get siteLabel => 'الموقع';

  @override
  String get statusLabel => 'الحالة';

  @override
  String get onTimeGrace => 'في الوقت (ضمن السماح)';

  @override
  String get freeOnTime => 'بصمة حرة — في الوقت';

  @override
  String get shiftComplete => 'وردية مكتملة — 11:55 س';

  @override
  String get timeFrom => 'الوقت من';

  @override
  String get serverTime => 'الخادم — غير قابل للتعديل';

  @override
  String get done => 'تم';

  @override
  String get punchVisibleToast => 'ظهر حضورك لدى الإدارة الآن';

  @override
  String metersShort(Object value) {
    return '$value م';
  }

  @override
  String get scheduleTitle => 'جدولي الأسبوعي';

  @override
  String get weeklyRecurring => 'متكرر أسبوعيًا';

  @override
  String get restDay => 'راحة';

  @override
  String get punchRules => 'قواعد البصمة';

  @override
  String get lateGrace => 'السماح بالتأخير';

  @override
  String get noDeduction => 'بدون خصم';

  @override
  String get punchWindow => 'نافذة البصمة';

  @override
  String get appClosesAfter => 'بعدها يُغلق التطبيق';

  @override
  String get bandOnTime => 'في الوقت';

  @override
  String get bandLate => 'متأخر — الخصم حسب قرار المالك';

  @override
  String get bandManual => 'تسجيل يدوي';

  @override
  String bandAfter(Object time) {
    return 'بعد $time';
  }

  @override
  String get recordTitle => 'سجلّي';

  @override
  String get statPresent => 'حضور';

  @override
  String get statLate => 'تأخير';

  @override
  String get statAbsent => 'غياب';

  @override
  String get statManual => 'يدوي';

  @override
  String get filterAll => 'الكل';

  @override
  String get kindApp => 'تطبيق';

  @override
  String get kindManual => 'يدوي';

  @override
  String get kindCorrection => 'تصحيح';

  @override
  String get kindAbsent => 'غياب';

  @override
  String get inLabel => 'دخول';

  @override
  String get outLabel => 'خروج';

  @override
  String get requestsTitle => 'طلباتي';

  @override
  String get requestsRaisedTitle => 'طلباتي المرفوعة';

  @override
  String get filterPending => 'معلق';

  @override
  String get filterApproved => 'معتمد';

  @override
  String get filterRejected => 'مرفوض';

  @override
  String get newRequest => 'طلب جديد';

  @override
  String get fabManual => 'تسجيل يدوي';

  @override
  String get fabSafety => 'طلب سيفتي';

  @override
  String get chooseRequestType => 'اختر نوع الطلب';

  @override
  String get reqCorrection => 'تصحيح بصمة';

  @override
  String get reqCorrectionSub => 'نسيت الحضور أو الانصراف، أو وقت خاطئ';

  @override
  String get reqLeave => 'طلب إجازة';

  @override
  String get reqLeaveSub => 'سنوية، مرضية، اضطرارية، بدون راتب';

  @override
  String get reqOther => 'طلب آخر';

  @override
  String get reqOtherSub => 'ملاحظة أو طلب للإدارة';

  @override
  String get stepRequester => 'مقدم الطلب';

  @override
  String get stepEngineer => 'مهندس الموقع';

  @override
  String get stepHr => 'الموارد البشرية';

  @override
  String get stepDone => 'تم';

  @override
  String get stepYou => 'أنت';

  @override
  String get stepOwner => 'مالك النظام';

  @override
  String get stepRegister => 'تسجيل';

  @override
  String get stepProjectManager => 'مدير المشروع';

  @override
  String get stepManager => 'المدير المباشر';

  @override
  String get reqSentSub => 'تقدر تتابع حالته من طلباتي';

  @override
  String get waitingFor => 'بانتظار';

  @override
  String get requestType => 'نوع الطلب';

  @override
  String get followInRequests => 'متابعة في طلباتي';

  @override
  String nowSuffix(Object no) {
    return '$no • الآن';
  }

  @override
  String get approvalPath => 'مسار الموافقة';

  @override
  String currentRecord(Object day) {
    return 'السجل الحالي — $day';
  }

  @override
  String get missingOut => 'انصراف ناقص';

  @override
  String get dayLabel => 'اليوم';

  @override
  String get correctionType => 'نوع التصحيح';

  @override
  String get corrForgotOut => 'نسيت الانصراف';

  @override
  String get corrForgotIn => 'نسيت الحضور';

  @override
  String get corrWrongTime => 'وقت خاطئ';

  @override
  String get corrWrongSite => 'موقع خاطئ';

  @override
  String get corrOutTime => 'وقت الانصراف الصحيح';

  @override
  String get corrInTime => 'وقت الحضور الصحيح';

  @override
  String get corrTime => 'الوقت الصحيح';

  @override
  String get corrSite => 'الموقع الصحيح';

  @override
  String get reasonLabel => 'السبب';

  @override
  String get attachOptional => 'إرفاق ملف (اختياري)';

  @override
  String get sendCorrection => 'إرسال طلب التصحيح';

  @override
  String get leaveType => 'نوع الإجازة';

  @override
  String get leaveAnnual => 'سنوية';

  @override
  String get leaveSick => 'مرضية';

  @override
  String get leaveEmergency => 'اضطرارية';

  @override
  String get leaveUnpaid => 'بدون راتب';

  @override
  String get fromLabel => 'من';

  @override
  String get toLabel => 'إلى';

  @override
  String durationDays(Object days) {
    return 'المدة: $days أيام';
  }

  @override
  String expectedReturn(Object date) {
    return 'العودة المتوقعة: $date';
  }

  @override
  String get substitute => 'الموظف البديل (اختياري)';

  @override
  String get chooseEmployee => 'اختر موظفًا';

  @override
  String get notesOptional => 'ملاحظات (اختياري)';

  @override
  String get attachSickDoc => 'إرفاق مستند — مطلوب للإجازة المرضية';

  @override
  String get leaveNote =>
      'بعد الاعتماد يتوقف تسجيل الحضور من التطبيق خلال أيام الإجازة، ويُطبع نموذج الإجازة بتوقيعات المعتمدين.';

  @override
  String get sendLeave => 'إرسال طلب الإجازة';

  @override
  String leaveItemTitle(Object days, Object type) {
    return 'إجازة $type — $days أيام';
  }

  @override
  String get categoryLabel => 'التصنيف';

  @override
  String get catAdmin => 'شؤون إدارية';

  @override
  String get catHousing => 'سكن';

  @override
  String get catTransport => 'مواصلات';

  @override
  String get catLetter => 'خطاب / شهادة';

  @override
  String get catComplaint => 'شكوى أو اقتراح';

  @override
  String get catOther => 'أخرى';

  @override
  String get subjectLabel => 'العنوان';

  @override
  String get detailsLabel => 'التفاصيل';

  @override
  String get otherNote => 'يصل الطلب للموارد البشرية، ويظهر في طلباتي بحالته.';

  @override
  String get activeStatus => '● نشط';

  @override
  String get readOnlyNote => 'البيانات للاطلاع فقط — أي تعديل يتم من الإدارة';

  @override
  String get nameLabel => 'الاسم';

  @override
  String get jobLabel => 'المهنة';

  @override
  String get mySites => 'مواقعي المحددة';

  @override
  String mySitesSub(Object count) {
    return '$count مواقع يمكنك التسجيل منها';
  }

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get sitesNote =>
      'يمكنك تسجيل الحضور والانصراف من هذه المواقع فقط. يحددها مالك النظام.';

  @override
  String rangeLabel(Object range) {
    return 'النطاق $range';
  }

  @override
  String get insideNow => 'داخل النطاق الآن';

  @override
  String get newMessageToAdmin => '✉ رسالة جديدة للإدارة';

  @override
  String get tabLetters => 'خطاباتي';

  @override
  String get tabMine => 'رسائلي';

  @override
  String get tabCircs => 'التعاميم';

  @override
  String get composeTitle => 'رسالة للإدارة';

  @override
  String get topicLabel => 'الموضوع';

  @override
  String get topicHint => 'مثال: طلب سلفة';

  @override
  String get messageHint => 'اكتب رسالتك…';

  @override
  String get sendToAdmin => 'إرسال للإدارة';

  @override
  String get msgMine => 'رسالة مني';

  @override
  String get msgCirc => 'تعميم';

  @override
  String get msgWarn => 'إنذار';

  @override
  String get msgTask => 'تكليف / مهمة خارجية';

  @override
  String get msgLetter => 'خطاب';

  @override
  String dueDate(Object date) {
    return 'موعد التنفيذ $date';
  }

  @override
  String get meLabel => 'أنا';

  @override
  String get adminLabel => 'الإدارة';

  @override
  String get replyHint => 'اكتب ردك…';

  @override
  String get send => 'إرسال';

  @override
  String get sendReply => 'إرسال الرد';

  @override
  String get acknowledge => 'تم الاطلاع';

  @override
  String yourReply(Object text) {
    return '💬 ردك: $text';
  }

  @override
  String get writeReplyFirst => 'اكتب الرد أولًا';

  @override
  String get sentOk => 'تم الإرسال ✓';

  @override
  String get replySentToAdmin => 'تم إرسال ردك للإدارة ✓';

  @override
  String get ackToast => 'تم تسجيل الاطلاع';

  @override
  String get writeSubjectBody => 'اكتب الموضوع والرسالة';

  @override
  String get messageSentToAdmin => 'تم إرسال رسالتك للإدارة ✓';

  @override
  String get adminReplied => 'ردت الإدارة على رسالتك';

  @override
  String get nowWord => 'الآن';

  @override
  String get teamTitle => 'فريقي';

  @override
  String teamWithMe(Object count) {
    return '$count معي';
  }

  @override
  String get teamNote =>
      'حدد الموظفين اللي معاك. يظهرون أولًا ومحددين تلقائيًا في التسجيل اليدوي ورفع الإضافيات.';

  @override
  String get searchHint => 'ابحث بالاسم أو الكود';

  @override
  String get segWithMe => 'معي';

  @override
  String get segAllEmployees => 'كل الموظفين';

  @override
  String get withMeToggle => '✓ معي';

  @override
  String get addToggle => '+ إضافة';

  @override
  String get saveTeam => 'حفظ الفريق';

  @override
  String teamSaved(Object count) {
    return 'تم حفظ الفريق';
  }

  @override
  String get engPunchCaption => 'بصمتي — وردية اليوم';

  @override
  String get teamToday => 'فريقي اليوم';

  @override
  String teamTodaySub(Object count, Object site) {
    return '$count موظفين معي • $site';
  }

  @override
  String get editTeam => 'تعديل الفريق';

  @override
  String get quickActions => 'إجراءات سريعة';

  @override
  String get tileManual => 'تسجيل حضور يدوي';

  @override
  String get tileManualSub => 'بصورة إثبات';

  @override
  String get tileExtras => 'رفع الإضافيات';

  @override
  String get tileExtrasSub => 'جمعة أو مناسبة';

  @override
  String get tileRental => 'تحضير الإيجارات';

  @override
  String get tileRentalSub => 'من تاريخ إلى تاريخ';

  @override
  String get tileStop => 'إيقاف عامل إيجاري';

  @override
  String get tileStopSub => 'طلب إيقاف للاعتماد';

  @override
  String get tileTeamSub => 'حدد الموظفين معك';

  @override
  String get tileMyRequestsSub => 'متابعة الاعتمادات';

  @override
  String get tileSafety => 'طلب سيفتي';

  @override
  String get tileSafetySub => 'مهمات سلامة للموظفين';

  @override
  String get tileEquip => 'المعدات';

  @override
  String get tileEquipSub => 'تحميل معدات على الموقع';

  @override
  String get tileMessages => 'الرسائل';

  @override
  String get tileMessagesSub => 'خطابات وتكليفات وتعاميم';

  @override
  String get chooseEmployees => 'اختر الموظفين';

  @override
  String get chooseEmployeesSub =>
      'فريقك محدد تلقائيًا — ويمكنك اختيار أي موظف من الشركة';

  @override
  String segMyTeam(Object count) {
    return 'فريقي ($count)';
  }

  @override
  String get noEmployeeSelected => 'لم يتم اختيار موظف';

  @override
  String get movementDetails => 'تفاصيل الحركة';

  @override
  String get movementType => 'نوع الحركة';

  @override
  String get mvIn => 'حضور';

  @override
  String get mvOut => 'انصراف';

  @override
  String get mvBoth => 'الاثنان';

  @override
  String get dateTime => 'التاريخ والوقت';

  @override
  String get rsPhone => 'عطل الجوال';

  @override
  String get rsNoNet => 'لا يوجد إنترنت';

  @override
  String get rsGps => 'خطأ في الموقع';

  @override
  String get rsNoSmart => 'لا يملك جوالًا ذكيًا';

  @override
  String get rsWindow => 'انتهاء نافذة البصمة';

  @override
  String get manualNotesHint => 'مثلًا: جوال الموظف مكسور، حضر مع الفريق';

  @override
  String get photoProof => 'صورة الإثبات';

  @override
  String get photoNote =>
      'صورة الإثبات مفعّلة من مالك النظام. التقط صورة تُظهر الموظف في مكان العمل.';

  @override
  String get photoTaken => 'تم التقاط الصورة — مع الوقت وموقع جوالك';

  @override
  String get takePhoto => 'التقاط الصورة';

  @override
  String get reviewSend => 'مراجعة وإرسال';

  @override
  String get employeesLabel => 'الموظفون';

  @override
  String get movementLabel => 'الحركة';

  @override
  String get timeLabel => 'الوقت';

  @override
  String get photoVisible => 'تظهر للمعتمدين فقط';

  @override
  String get approvalPathOwner => 'مسار الاعتماد (يحدده المالك)';

  @override
  String get stepUpload => 'أنت\nرفع';

  @override
  String get stepOwnerTwo => 'مالك\nالنظام';

  @override
  String get stepRecordAttendance => 'تسجيل\nالحضور';

  @override
  String get next => 'التالي';

  @override
  String get sendForApproval => 'إرسال للاعتماد';

  @override
  String get sentForApproval => 'أُرسل للاعتماد';

  @override
  String get notCountedUntil => 'لا يُحتسب الحضور قبل الاعتماد النهائي';

  @override
  String manualItemTitle(Object count) {
    return 'حضور يدوي — $count موظف';
  }

  @override
  String get segFriday => 'جمعة';

  @override
  String get segOccasion => 'مناسبة';

  @override
  String get segHours => 'ساعات';

  @override
  String get chooseSite => 'اختر الموقع';

  @override
  String employeesSelected(Object count) {
    return 'الموظفون — تم تحديد $count';
  }

  @override
  String totalHours(Object hours) {
    return ' • إجمالي $hours ساعة';
  }

  @override
  String get selectMyTeam => 'تحديد فريقي';

  @override
  String hoursValue(Object hours) {
    return '$hours س';
  }

  @override
  String get extrasNote =>
      'يمر بسلسلة اعتماد الإضافيات: مدير المشروع ← المالك. لا يُسمح بتكرار نفس الموظف لنفس اليوم.';

  @override
  String submitExtras(Object count) {
    return 'رفع الإضافي — $count موظفين';
  }

  @override
  String get chooseSiteFirst => 'اختر الموقع أولًا';

  @override
  String get extrasSent => 'تم رفع الإضافي';

  @override
  String extrasSentSub(Object kind, Object site) {
    return '$kind — $site — بانتظار الاعتماد';
  }

  @override
  String extrasItemTitle(Object count, Object kind) {
    return 'إضافي $kind — $count موظفين';
  }

  @override
  String periodDays(Object days) {
    return 'الفترة: $days أيام';
  }

  @override
  String get changePeriod => 'تغيير الفترة';

  @override
  String presentOf(Object days, Object n, Object total) {
    return 'حاضر $n من $total — $days يومًا';
  }

  @override
  String get selectAll => 'تحديد الكل';

  @override
  String get submitRental => 'رفع التحضير للاعتماد';

  @override
  String dupWarning(Object date) {
    return '⚠ محضّر في موقع آخر يوم $date';
  }

  @override
  String workerDays(Object days, Object job) {
    return '$job • $days أيام';
  }

  @override
  String dupToast(Object date, Object site) {
    return '⚠ لا يمكن تحضير العامل مرتين لنفس التاريخ — محضّر في $site يوم $date';
  }

  @override
  String rentalSentToast(Object range) {
    return 'رُفع تحضير $range لاعتماد مدير المشروع';
  }

  @override
  String get calHintStart => 'اضغط يوم البداية ثم يوم النهاية';

  @override
  String get calHintEnd => 'اختر يوم النهاية';

  @override
  String calHintRange(Object days, Object from, Object to) {
    return 'من $from إلى $to — $days أيام';
  }

  @override
  String get confirmPeriod => 'تأكيد الفترة';

  @override
  String get calWeekdays => 'س,ح,ن,ث,ر,خ,ج';

  @override
  String get workerLabel => 'العامل';

  @override
  String get stopDate => 'تاريخ الإيقاف';

  @override
  String get stopReason => 'سبب الإيقاف';

  @override
  String get stNoNeed => 'عدم الحاجة';

  @override
  String get stWorkerRequest => 'طلب العامل';

  @override
  String get stDiscipline => 'عدم الانضباط';

  @override
  String get stopNote =>
      'بعد الاعتماد يظهر العامل متوقفًا في مسير الشهر، ويتاح للمالك تصفية حسابه بالكامل.';

  @override
  String get stepOwnerShort => 'المالك';

  @override
  String get sendStop => 'إرسال طلب الإيقاف';

  @override
  String stopSentToast(Object name) {
    return 'أُرسل طلب إيقاف $name لاعتماد مدير المشروع';
  }

  @override
  String get forWhom => 'لمن الطلب؟';

  @override
  String get forWhomSub => 'اختر الموظفين — تقدر تختار أكثر من شخص';

  @override
  String get segRentalLabor => 'عمالة إيجارية';

  @override
  String get itemsNeeded => 'الأصناف المطلوبة';

  @override
  String get itemsNeededSub => 'اختر لكل شخص حتى 3 أصناف';

  @override
  String pickCount(Object n) {
    return '$n / 3';
  }

  @override
  String chooseSize(Object group) {
    return '$group — اختر المقاس';
  }

  @override
  String chooseKind(Object group) {
    return '$group — اختر النوع';
  }

  @override
  String get recentWarnHint =>
      '⚠ استلم نفس الصنف خلال آخر 3 أشهر — القرار للمالك';

  @override
  String get maxItems => 'الحد الأقصى 3 أصناف لكل شخص';

  @override
  String get reviewRequest => 'مراجعة الطلب';

  @override
  String receivedWarn(Object date, Object days, Object item) {
    return 'استلم $item قبل $days يومًا ($date) — أقل من 3 أشهر. القرار للمالك.';
  }

  @override
  String get stockTotal => 'إجمالي الصرف من المخزون';

  @override
  String stockChip(Object item, Object qty, Object stock) {
    return '$item × $qty (المتاح $stock)';
  }

  @override
  String get safetyNote =>
      'المالك يوافق أو يرفض لكل موظف. بعد الموافقة يُسجَّل الصرف في صفحة السيفتي ويُخصم من المخزون تلقائيًا.';

  @override
  String get stepIssue => 'الصرف والخصم';

  @override
  String nextWithCount(Object count) {
    return 'التالي — $count موظفين';
  }

  @override
  String get pickItemEach => 'اختر صنفًا لكل شخص';

  @override
  String get sendToOwner => 'إرسال الطلب للمالك';

  @override
  String get safetySent => 'أُرسل طلب السيفتي';

  @override
  String get safetySentSub => 'لا يُخصم من المخزون قبل موافقة المالك';

  @override
  String safetyItemTitle(Object count) {
    return 'طلب سيفتي — $count موظفين';
  }

  @override
  String get equipTitle => 'معدات المواقع';

  @override
  String get pickSiteStep => '1. اختر الموقع (من مواقعنا)';

  @override
  String get onSiteNow => 'على هذا الموقع الآن';

  @override
  String get loadNewStep => '2. حمّل معدات جديدة على الموقع';

  @override
  String get fromDate => 'من تاريخ';

  @override
  String loadButton(Object count, Object site) {
    return 'تحميل $count على $site';
  }

  @override
  String get chooseEquipFirst => 'اختر المعدات أولًا';

  @override
  String get equipNote =>
      'المعدات اللي بتحمّلها بتظهر للإدارة في الداشبورد ← المعدات ← تسجيلات المهندسين، وتتحسب تكلفتها على الموقع.';

  @override
  String get working => 'تعمل';

  @override
  String get broken => 'عطل';

  @override
  String get reportFault => 'تسجيل عطل';

  @override
  String get markFixed => 'تم الإصلاح';

  @override
  String get releaseEquip => 'إنهاء / إرجاع من الموقع';

  @override
  String equipSince(Object code, Object date) {
    return '$code • منذ $date';
  }

  @override
  String equipAvailable(Object code) {
    return '$code • متاحة';
  }

  @override
  String get noEquipOnSite => 'لا توجد معدات على هذا الموقع';

  @override
  String get allEquipLoaded => 'كل المعدات محمّلة على مواقع';

  @override
  String get faultToast => 'تم تسجيل العطل — وصل للإدارة';

  @override
  String get fixedToast => 'تم تسجيل الإصلاح';

  @override
  String get releasedToast => 'تم إنهاء المعدة من الموقع';

  @override
  String loadedToast(Object count, Object site) {
    return 'تم تحميل $count معدة على $site ✓';
  }

  @override
  String get permissionsBy => 'صلاحياتك يحددها مالك النظام';

  @override
  String get availableActions => 'إجراءات متاحة لك';

  @override
  String permAllowed(Object name) {
    return '✓ $name';
  }

  @override
  String permDenied(Object name) {
    return '✕ $name';
  }

  @override
  String get tileSafetyWorkersSub => 'مهمات سلامة للعمال';

  @override
  String get locationErrorTitle => 'تعذر تحديد الموقع';

  @override
  String get locationDenied => 'اسمح للتطبيق بالوصول لموقعك علشان تسجل الحضور';

  @override
  String get locationDeniedForever =>
      'صلاحية الموقع مرفوضة — فعّلها من الإعدادات';

  @override
  String get locationServiceOff =>
      'خدمة الموقع (GPS) مقفولة — شغّلها وحاول تاني';

  @override
  String get locationTimeout =>
      'تعذر تحديد موقعك — جرّب في مكان مفتوح وحاول تاني';

  @override
  String get locationMocked =>
      'تم اكتشاف موقع وهمي — أوقف تطبيقات تغيير الموقع';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String accuracyLabel(Object m) {
    return 'دقة ±$m م';
  }

  @override
  String kmShort(Object value) {
    return '$value كم';
  }

  @override
  String get demoAccounts => 'حسابات تجريبية (للمعاينة)';

  @override
  String get roleEmployee => 'موظف';

  @override
  String get roleEngineer => 'مهندس موقع';

  @override
  String get roleSupervisor => 'مراقب عمال';

  @override
  String get loginRequired => 'أدخل اسم المستخدم وكلمة المرور';

  @override
  String get dashboardAccount =>
      'هذا الحساب خاص بلوحة التحكم وليس تطبيق الجوال';

  @override
  String get passwordHint => 'أدخل كلمة المرور';

  @override
  String get userHint => 'رقم الحساب أو البريد الإلكتروني';

  @override
  String get changePasswordTitle => 'تغيير كلمة المرور';

  @override
  String get changePasswordSub => 'يجب تغيير كلمة المرور قبل المتابعة';

  @override
  String get currentPassword => 'كلمة المرور الحالية';

  @override
  String get newPassword => 'كلمة المرور الجديدة';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get passwordsMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get passwordTooShort => 'كلمة المرور 6 أحرف على الأقل';

  @override
  String get save => 'حفظ';

  @override
  String get resetCode => 'رمز الاستعادة';

  @override
  String get resetCodeHint => 'الرمز المرسل إليك';

  @override
  String get sendCode => 'إرسال الرمز';

  @override
  String get resetPassword => 'تعيين كلمة المرور';

  @override
  String get passwordChanged => 'تم تغيير كلمة المرور';

  @override
  String get identifierLabel => 'رقم الحساب أو البريد';

  @override
  String get codeSent => 'تم إرسال رمز الاستعادة';

  @override
  String get greetingMorning => 'صباح الخير';

  @override
  String get loadError => 'تعذر تحميل البيانات';

  @override
  String get emptyList => 'لا توجد بيانات بعد';

  @override
  String get noShiftToday => 'لا توجد وردية اليوم';

  @override
  String shiftOfDay(Object date) {
    return 'وردية اليوم — $date';
  }

  @override
  String shiftEndsNextDay(Object day) {
    return 'تنتهي صباح $day';
  }

  @override
  String graceChip(Object value) {
    return 'سماح $value';
  }

  @override
  String windowChip(Object value) {
    return 'نافذة البصمة $value';
  }

  @override
  String get lateByLabel => ' — متأخر ';

  @override
  String shiftDoneToday(Object value) {
    return 'أنهيت ورديتك اليوم — $value';
  }

  @override
  String get workedLabel => 'مدة العمل: ';

  @override
  String get stWaiting => 'لم يسجّل';

  @override
  String get stPresent => 'حاضر';

  @override
  String get stLate => 'متأخر';

  @override
  String get stAbsent => 'غائب';

  @override
  String get stLeave => 'إجازة';

  @override
  String get stOff => 'راحة';

  @override
  String get stCheckedIn => 'في العمل';

  @override
  String get stManual => 'يدوي';

  @override
  String get teamNoteApi =>
      'فريقك حسب المواقع المسندة لك، مع حالة حضور كل موظف اليوم.';

  @override
  String teamCount(Object count) {
    return '$count موظف';
  }

  @override
  String sitesLine(Object names) {
    return 'مواقعي: $names';
  }

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get chk_active => 'موظف نشط';

  @override
  String get chk_shift => 'وردية محددة';

  @override
  String get chk_leave => 'ليس في إجازة';

  @override
  String get chk_workingDay => 'يوم عمل';

  @override
  String get chk_window => 'داخل نافذة البصمة';

  @override
  String get chk_range => 'داخل نطاق الموقع';

  @override
  String get chk_sequence => 'غير مكرر';

  @override
  String get chk_device => 'الجهاز مفعّل';

  @override
  String get checkingGate => 'جارٍ التحقق من شروط البصمة…';

  @override
  String get blockedTitle => 'لا يمكن تسجيل البصمة الآن';

  @override
  String get selfieNeeded => 'التقط صورة سيلفي لتوثيق البصمة';

  @override
  String lateStatus(Object value) {
    return 'متأخر $value';
  }

  @override
  String get onTimeStatus => 'في الوقت';

  @override
  String workedTotal(Object value) {
    return 'مدة العمل $value';
  }

  @override
  String siteRangeLine(Object site, Object range) {
    return '$site — النطاق $range';
  }

  @override
  String get unavailableTitle => 'الخدمة غير متاحة حالياً';

  @override
  String get unavailableSub => 'سيتم تفعيل هذه الخدمة قريباً.';

  @override
  String get filterCancelled => 'ملغى';

  @override
  String get cancelRequest => 'إلغاء الطلب';

  @override
  String get cancelRequestAsk => 'هل تريد إلغاء هذا الطلب؟';

  @override
  String get requestCancelled => 'تم إلغاء الطلب';

  @override
  String get requestDetails => 'تفاصيل الطلب';

  @override
  String get siteNone => 'لا يوجد موقع';

  @override
  String get reqManualTile => 'حضور يدوي لفريقك';

  @override
  String get reqManualSub => 'سجّل حضور/انصراف موظفين تعذّر عليهم البصمة';

  @override
  String get rsExternal => 'مهمة خارجية';

  @override
  String get rsTraining => 'تدريب';

  @override
  String get rsPermission => 'استئذان';

  @override
  String get chooseDate => 'اختر التاريخ';

  @override
  String get confirm => 'تأكيد';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get languageLabel => 'اللغة';

  @override
  String get languageValue => 'العربية';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get departmentLabel => 'القسم';

  @override
  String get custodyTitle => 'العهدة';

  @override
  String get documentsTitle => 'المستندات';

  @override
  String docExpiry(Object date) {
    return 'تنتهي $date';
  }

  @override
  String get docExpired => 'منتهي';

  @override
  String docDaysLeft(Object n) {
    return 'متبقٍ $n يوم';
  }

  @override
  String distanceAway(Object d) {
    return 'تبعد $d';
  }

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get markAllRead => 'قراءة الكل';

  @override
  String get fromCamera => 'التقاط بالكاميرا';

  @override
  String get fromGallery => 'اختيار من المعرض';

  @override
  String attachedFile(Object name) {
    return 'تم إرفاق: $name';
  }

  @override
  String get attachRequired => 'أرفق المستند المطلوب';

  @override
  String get chooseTime => 'اختر الوقت';

  @override
  String get checkOutTime => 'وقت الانصراف';

  @override
  String get checkInTime => 'وقت الحضور';

  @override
  String get retakePhoto => 'إعادة التصوير';

  @override
  String get takeProofPhoto => 'التقط صورة الإثبات';

  @override
  String get serviceSoon => 'هذه الخدمة بانتظار تفعيلها من الخادم';

  @override
  String get noRecordDay => 'لا يوجد سجل لهذا اليوم';

  @override
  String get noEmployees => 'لا يوجد موظفون';

  @override
  String get attachmentsLabel => 'المرفقات';

  @override
  String get decidedByLabel => 'صاحب القرار';

  @override
  String get requesterLabel => 'مقدم الطلب';

  @override
  String equipSkipped(String names) {
    return 'لم تُنقل: $names';
  }

  @override
  String get clearSelection => 'إلغاء التحديد';

  @override
  String get searchSite => 'ابحث باسم الموقع';

  @override
  String get searchAny => 'ابحث…';

  @override
  String get searchEquip => 'ابحث باسم المعدة أو الكود';

  @override
  String get searchMessages => 'ابحث في الرسائل';

  @override
  String get searchRequests => 'ابحث برقم الطلب أو العنوان';

  @override
  String teamDroppedOffSite(int count) {
    return 'تمت إزالة $count من خارج مواقعك من فريقك';
  }

  @override
  String get addRentalWorker => 'تعيين عامل إيجاري';

  @override
  String get rwName => 'اسم العامل';

  @override
  String get rwIqama => 'رقم الإقامة';

  @override
  String get rwNationality => 'الجنسية';

  @override
  String get rwJob => 'المهنة';

  @override
  String get rwDailyRate => 'اليومية (ر.س)';

  @override
  String get rwStart => 'تاريخ البدء';

  @override
  String rwSent(String name) {
    return 'تم إرسال تعيين $name للاعتماد';
  }

  @override
  String get rwInvalid => 'أكمل الاسم والمهنة والموقع واليومية';

  @override
  String get fileOpenFailed => 'تعذر فتح الملف';

  @override
  String get openInBrowser => 'فتح في المتصفح';

  @override
  String get tileAddRental => 'تعيين عامل إيجاري';

  @override
  String get tileAddRentalSub => 'عامل جديد على الموقع';

  @override
  String get deviceAutoRequested =>
      'أُرسل طلب تفعيل هذا الجهاز تلقائيًا، بانتظار موافقة الإدارة';

  @override
  String get changePhoto => 'تغيير الصورة';

  @override
  String get photoUpdated => 'تم تحديث الصورة';

  @override
  String get safetyWarnings => 'تنبيهات من المستودع:';

  @override
  String get addAnotherPhoto => 'إضافة صورة أخرى (اختياري)';

  @override
  String get rentalPending => 'بانتظار اعتماد التعيين';

  @override
  String get rentalPendingToast => 'لا يمكن تحضيره قبل اعتماد طلب تعيينه';

  @override
  String get deviceNotActive => 'الجهاز غير مفعّل';

  @override
  String get deviceWaitApproval =>
      'بعد موافقة الإدارة سجّل الدخول مرة أخرى من نفس الجهاز.';

  @override
  String get deviceAlreadyAsked =>
      'الطلب مُرسل من قبل وما زال بانتظار موافقة الإدارة.';

  @override
  String get gotIt => 'حسنًا';

  @override
  String get chk_minimumStay => 'مضى وقت كافٍ على حضورك';

  @override
  String punchOutAt(String time) {
    return 'الانصراف متاح الساعة $time';
  }

  @override
  String get punchOutConfirm => 'هل تريد تسجيل الانصراف الآن؟';

  @override
  String get punchOutConfirmHint =>
      'الانصراف ينهي يوم عملك. إذا كنت ما زلت تعمل فاضغط رجوع.';

  @override
  String get punchOutYes => 'نعم، تسجيل الانصراف';

  @override
  String get punchOutNo => 'رجوع، ما زلت أعمل';

  @override
  String get selfieHint => 'ضع وجهك داخل الصورة ثم اضغط زر التصوير';

  @override
  String get usePhoto => 'استخدام الصورة';

  @override
  String get cameraClose => 'إغلاق';

  @override
  String get cameraFlip => 'تبديل الكاميرا';

  @override
  String get cameraDenied => 'اسمح للتطبيق باستخدام الكاميرا لالتقاط الصورة';

  @override
  String get cameraFailed => 'تعذر تشغيل الكاميرا';

  @override
  String get useSystemCamera => 'استخدام كاميرا الهاتف';
}
