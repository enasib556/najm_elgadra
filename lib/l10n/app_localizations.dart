import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'Najm Elgadra'**
  String get appTitle;

  /// No description provided for @back.
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get back;

  /// No description provided for @inboxTitle.
  ///
  /// In ar, this message translates to:
  /// **'الرسائل والتعاميم'**
  String get inboxTitle;

  /// No description provided for @circularPrefix.
  ///
  /// In ar, this message translates to:
  /// **'تعميم:'**
  String get circularPrefix;

  /// No description provided for @splashBrand.
  ///
  /// In ar, this message translates to:
  /// **'NAJM'**
  String get splashBrand;

  /// No description provided for @splashCompany.
  ///
  /// In ar, this message translates to:
  /// **'نجم الغدراء للمقاولات'**
  String get splashCompany;

  /// No description provided for @loginWelcome.
  ///
  /// In ar, this message translates to:
  /// **'أهلًا بك في\nتطبيق حضوري'**
  String get loginWelcome;

  /// No description provided for @loginSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'سجّل حضورك وانصرافك من موقع العمل'**
  String get loginSubtitle;

  /// No description provided for @loginUserLabel.
  ///
  /// In ar, this message translates to:
  /// **'اسم المستخدم أو كود الموظف'**
  String get loginUserLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get passwordLabel;

  /// No description provided for @loginOwnerNote.
  ///
  /// In ar, this message translates to:
  /// **'الحساب ينشئه مالك النظام'**
  String get loginOwnerNote;

  /// No description provided for @forgotPasswordLink.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور؟'**
  String get forgotPasswordLink;

  /// No description provided for @loginButton.
  ///
  /// In ar, this message translates to:
  /// **'دخول'**
  String get loginButton;

  /// No description provided for @loginPlatforms.
  ///
  /// In ar, this message translates to:
  /// **'Android • iOS • المتصفح — بنفس الحساب'**
  String get loginPlatforms;

  /// No description provided for @forgotTitle.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور؟'**
  String get forgotTitle;

  /// No description provided for @forgotSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أدخل بياناتك وسيصل طلب إعادة التعيين لمالك النظام'**
  String get forgotSubtitle;

  /// No description provided for @employeeCode.
  ///
  /// In ar, this message translates to:
  /// **'كود الموظف'**
  String get employeeCode;

  /// No description provided for @nationalId.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهوية'**
  String get nationalId;

  /// No description provided for @nationalIdHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقم الهوية'**
  String get nationalIdHint;

  /// No description provided for @forgotNote.
  ///
  /// In ar, this message translates to:
  /// **'كلمات المرور ينشئها ويغيّرها مالك النظام فقط، حفاظًا على أمان الحسابات.'**
  String get forgotNote;

  /// No description provided for @sendRequest.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الطلب'**
  String get sendRequest;

  /// No description provided for @backToLogin.
  ///
  /// In ar, this message translates to:
  /// **'رجوع لتسجيل الدخول'**
  String get backToLogin;

  /// No description provided for @requestSentTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال طلبك'**
  String get requestSentTitle;

  /// No description provided for @forgotSentSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'سيتواصل معك مالك النظام بكلمة مرور جديدة'**
  String get forgotSentSubtitle;

  /// No description provided for @requestNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم الطلب'**
  String get requestNumber;

  /// No description provided for @sentTo.
  ///
  /// In ar, this message translates to:
  /// **'أُرسل إلى'**
  String get sentTo;

  /// No description provided for @systemOwner.
  ///
  /// In ar, this message translates to:
  /// **'مالك النظام'**
  String get systemOwner;

  /// No description provided for @navHome.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get navHome;

  /// No description provided for @navRecord.
  ///
  /// In ar, this message translates to:
  /// **'سجلّي'**
  String get navRecord;

  /// No description provided for @navPunch.
  ///
  /// In ar, this message translates to:
  /// **'بصمة'**
  String get navPunch;

  /// No description provided for @navRequests.
  ///
  /// In ar, this message translates to:
  /// **'طلباتي'**
  String get navRequests;

  /// No description provided for @navProfile.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get navProfile;

  /// No description provided for @navTeam.
  ///
  /// In ar, this message translates to:
  /// **'فريقي'**
  String get navTeam;

  /// No description provided for @navRental.
  ///
  /// In ar, this message translates to:
  /// **'الإيجارات'**
  String get navRental;

  /// No description provided for @greetingEvening.
  ///
  /// In ar, this message translates to:
  /// **'مساء الخير'**
  String get greetingEvening;

  /// No description provided for @thisWeek.
  ///
  /// In ar, this message translates to:
  /// **'هذا الأسبوع'**
  String get thisWeek;

  /// No description provided for @myScheduleLink.
  ///
  /// In ar, this message translates to:
  /// **'جدولي ←'**
  String get myScheduleLink;

  /// No description provided for @services.
  ///
  /// In ar, this message translates to:
  /// **'الخدمات'**
  String get services;

  /// No description provided for @punchIn.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الحضور'**
  String get punchIn;

  /// No description provided for @punchOut.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الانصراف'**
  String get punchOut;

  /// No description provided for @insidePunchWindow.
  ///
  /// In ar, this message translates to:
  /// **'داخل نافذة البصمة'**
  String get insidePunchWindow;

  /// No description provided for @punchedInAt.
  ///
  /// In ar, this message translates to:
  /// **'حضرت {time}'**
  String punchedInAt(Object time);

  /// No description provided for @nowLabel.
  ///
  /// In ar, this message translates to:
  /// **'الوقت الآن '**
  String get nowLabel;

  /// No description provided for @graceLeftLabel.
  ///
  /// In ar, this message translates to:
  /// **' — باقي على نهاية السماح '**
  String get graceLeftLabel;

  /// No description provided for @workDurationLabel.
  ///
  /// In ar, this message translates to:
  /// **'مدة العمل '**
  String get workDurationLabel;

  /// No description provided for @expectedOutLabel.
  ///
  /// In ar, this message translates to:
  /// **' — الانصراف المتوقع '**
  String get expectedOutLabel;

  /// No description provided for @tileRecord.
  ///
  /// In ar, this message translates to:
  /// **'سجلّي'**
  String get tileRecord;

  /// No description provided for @tileRecordSub.
  ///
  /// In ar, this message translates to:
  /// **'حضوري يومًا بيوم'**
  String get tileRecordSub;

  /// No description provided for @tileSchedule.
  ///
  /// In ar, this message translates to:
  /// **'جدولي'**
  String get tileSchedule;

  /// No description provided for @tileScheduleSub.
  ///
  /// In ar, this message translates to:
  /// **'الوردية الأسبوعية'**
  String get tileScheduleSub;

  /// No description provided for @tileRequests.
  ///
  /// In ar, this message translates to:
  /// **'طلباتي'**
  String get tileRequests;

  /// No description provided for @tileRequestsSub.
  ///
  /// In ar, this message translates to:
  /// **'إجازة، تصحيح بصمة'**
  String get tileRequestsSub;

  /// No description provided for @tileProfile.
  ///
  /// In ar, this message translates to:
  /// **'بياناتي'**
  String get tileProfile;

  /// No description provided for @tileProfileSub.
  ///
  /// In ar, this message translates to:
  /// **'للاطلاع فقط'**
  String get tileProfileSub;

  /// No description provided for @tileInbox.
  ///
  /// In ar, this message translates to:
  /// **'الرسائل'**
  String get tileInbox;

  /// No description provided for @tileInboxSub.
  ///
  /// In ar, this message translates to:
  /// **'إنذارات وخطابات وتكليفات'**
  String get tileInboxSub;

  /// No description provided for @mySitesCount.
  ///
  /// In ar, this message translates to:
  /// **'مواقعي: {count}'**
  String mySitesCount(Object count);

  /// No description provided for @recenter.
  ///
  /// In ar, this message translates to:
  /// **'إعادة تحديد الموقع'**
  String get recenter;

  /// No description provided for @locating.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ تحديد موقعك…'**
  String get locating;

  /// No description provided for @locatingHint.
  ///
  /// In ar, this message translates to:
  /// **'يُقرأ الموقع الآن فقط، بدون تتبع'**
  String get locatingHint;

  /// No description provided for @insideSite.
  ///
  /// In ar, this message translates to:
  /// **'داخل نطاق {site}'**
  String insideSite(Object site);

  /// No description provided for @autoPickedSite.
  ///
  /// In ar, this message translates to:
  /// **'تم اختيار الموقع تلقائيًا من مواقعك'**
  String get autoPickedSite;

  /// No description provided for @outsideSites.
  ///
  /// In ar, this message translates to:
  /// **'أنت خارج نطاق مواقعك'**
  String get outsideSites;

  /// No description provided for @nearestSite.
  ///
  /// In ar, this message translates to:
  /// **'أقرب موقع: {site} — النطاق {range}'**
  String nearestSite(Object range, Object site);

  /// No description provided for @freePunchLocating.
  ///
  /// In ar, this message translates to:
  /// **'بصمة حرة — جارٍ تحديد مكانك…'**
  String get freePunchLocating;

  /// No description provided for @freePunchOk.
  ///
  /// In ar, this message translates to:
  /// **'بصمة حرة — مسموح لك من أي مكان'**
  String get freePunchOk;

  /// No description provided for @freeDistance.
  ///
  /// In ar, this message translates to:
  /// **'حر'**
  String get freeDistance;

  /// No description provided for @checkActive.
  ///
  /// In ar, this message translates to:
  /// **'موظف نشط'**
  String get checkActive;

  /// No description provided for @checkNotOnLeave.
  ///
  /// In ar, this message translates to:
  /// **'ليس في إجازة'**
  String get checkNotOnLeave;

  /// No description provided for @checkShiftToday.
  ///
  /// In ar, this message translates to:
  /// **'وردية اليوم 8 م'**
  String get checkShiftToday;

  /// No description provided for @checkInWindow.
  ///
  /// In ar, this message translates to:
  /// **'داخل نافذة البصمة'**
  String get checkInWindow;

  /// No description provided for @checkInRange.
  ///
  /// In ar, this message translates to:
  /// **'داخل نطاق الموقع'**
  String get checkInRange;

  /// No description provided for @checkNotDuplicate.
  ///
  /// In ar, this message translates to:
  /// **'غير مكرر'**
  String get checkNotDuplicate;

  /// No description provided for @askEngineer.
  ///
  /// In ar, this message translates to:
  /// **'لا أستطيع التسجيل؟ اطلب من المهندس'**
  String get askEngineer;

  /// No description provided for @askEngineerSent.
  ///
  /// In ar, this message translates to:
  /// **'أُرسل تنبيه لمهندس الموقع م. خالد منصور ليسجلك يدويًا'**
  String get askEngineerSent;

  /// No description provided for @punchedInTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل الحضور'**
  String get punchedInTitle;

  /// No description provided for @punchedOutTitle.
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل الانصراف'**
  String get punchedOutTitle;

  /// No description provided for @siteLabel.
  ///
  /// In ar, this message translates to:
  /// **'الموقع'**
  String get siteLabel;

  /// No description provided for @statusLabel.
  ///
  /// In ar, this message translates to:
  /// **'الحالة'**
  String get statusLabel;

  /// No description provided for @onTimeGrace.
  ///
  /// In ar, this message translates to:
  /// **'في الوقت (ضمن السماح)'**
  String get onTimeGrace;

  /// No description provided for @freeOnTime.
  ///
  /// In ar, this message translates to:
  /// **'بصمة حرة — في الوقت'**
  String get freeOnTime;

  /// No description provided for @shiftComplete.
  ///
  /// In ar, this message translates to:
  /// **'وردية مكتملة — 11:55 س'**
  String get shiftComplete;

  /// No description provided for @timeFrom.
  ///
  /// In ar, this message translates to:
  /// **'الوقت من'**
  String get timeFrom;

  /// No description provided for @serverTime.
  ///
  /// In ar, this message translates to:
  /// **'الخادم — غير قابل للتعديل'**
  String get serverTime;

  /// No description provided for @done.
  ///
  /// In ar, this message translates to:
  /// **'تم'**
  String get done;

  /// No description provided for @punchVisibleToast.
  ///
  /// In ar, this message translates to:
  /// **'ظهر حضورك لدى الإدارة الآن'**
  String get punchVisibleToast;

  /// No description provided for @metersShort.
  ///
  /// In ar, this message translates to:
  /// **'{value} م'**
  String metersShort(Object value);

  /// No description provided for @scheduleTitle.
  ///
  /// In ar, this message translates to:
  /// **'جدولي الأسبوعي'**
  String get scheduleTitle;

  /// No description provided for @weeklyRecurring.
  ///
  /// In ar, this message translates to:
  /// **'متكرر أسبوعيًا'**
  String get weeklyRecurring;

  /// No description provided for @restDay.
  ///
  /// In ar, this message translates to:
  /// **'راحة'**
  String get restDay;

  /// No description provided for @punchRules.
  ///
  /// In ar, this message translates to:
  /// **'قواعد البصمة'**
  String get punchRules;

  /// No description provided for @lateGrace.
  ///
  /// In ar, this message translates to:
  /// **'السماح بالتأخير'**
  String get lateGrace;

  /// No description provided for @noDeduction.
  ///
  /// In ar, this message translates to:
  /// **'بدون خصم'**
  String get noDeduction;

  /// No description provided for @punchWindow.
  ///
  /// In ar, this message translates to:
  /// **'نافذة البصمة'**
  String get punchWindow;

  /// No description provided for @appClosesAfter.
  ///
  /// In ar, this message translates to:
  /// **'بعدها يُغلق التطبيق'**
  String get appClosesAfter;

  /// No description provided for @bandOnTime.
  ///
  /// In ar, this message translates to:
  /// **'في الوقت'**
  String get bandOnTime;

  /// No description provided for @bandLate.
  ///
  /// In ar, this message translates to:
  /// **'متأخر — الخصم حسب قرار المالك'**
  String get bandLate;

  /// No description provided for @bandManual.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل يدوي'**
  String get bandManual;

  /// No description provided for @bandAfter.
  ///
  /// In ar, this message translates to:
  /// **'بعد {time}'**
  String bandAfter(Object time);

  /// No description provided for @recordTitle.
  ///
  /// In ar, this message translates to:
  /// **'سجلّي'**
  String get recordTitle;

  /// No description provided for @statPresent.
  ///
  /// In ar, this message translates to:
  /// **'حضور'**
  String get statPresent;

  /// No description provided for @statLate.
  ///
  /// In ar, this message translates to:
  /// **'تأخير'**
  String get statLate;

  /// No description provided for @statAbsent.
  ///
  /// In ar, this message translates to:
  /// **'غياب'**
  String get statAbsent;

  /// No description provided for @statManual.
  ///
  /// In ar, this message translates to:
  /// **'يدوي'**
  String get statManual;

  /// No description provided for @filterAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get filterAll;

  /// No description provided for @kindApp.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق'**
  String get kindApp;

  /// No description provided for @kindManual.
  ///
  /// In ar, this message translates to:
  /// **'يدوي'**
  String get kindManual;

  /// No description provided for @kindCorrection.
  ///
  /// In ar, this message translates to:
  /// **'تصحيح'**
  String get kindCorrection;

  /// No description provided for @kindAbsent.
  ///
  /// In ar, this message translates to:
  /// **'غياب'**
  String get kindAbsent;

  /// No description provided for @inLabel.
  ///
  /// In ar, this message translates to:
  /// **'دخول'**
  String get inLabel;

  /// No description provided for @outLabel.
  ///
  /// In ar, this message translates to:
  /// **'خروج'**
  String get outLabel;

  /// No description provided for @requestsTitle.
  ///
  /// In ar, this message translates to:
  /// **'طلباتي'**
  String get requestsTitle;

  /// No description provided for @requestsRaisedTitle.
  ///
  /// In ar, this message translates to:
  /// **'طلباتي المرفوعة'**
  String get requestsRaisedTitle;

  /// No description provided for @filterPending.
  ///
  /// In ar, this message translates to:
  /// **'معلق'**
  String get filterPending;

  /// No description provided for @filterApproved.
  ///
  /// In ar, this message translates to:
  /// **'معتمد'**
  String get filterApproved;

  /// No description provided for @filterRejected.
  ///
  /// In ar, this message translates to:
  /// **'مرفوض'**
  String get filterRejected;

  /// No description provided for @newRequest.
  ///
  /// In ar, this message translates to:
  /// **'طلب جديد'**
  String get newRequest;

  /// No description provided for @fabManual.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل يدوي'**
  String get fabManual;

  /// No description provided for @fabSafety.
  ///
  /// In ar, this message translates to:
  /// **'طلب سيفتي'**
  String get fabSafety;

  /// No description provided for @chooseRequestType.
  ///
  /// In ar, this message translates to:
  /// **'اختر نوع الطلب'**
  String get chooseRequestType;

  /// No description provided for @reqCorrection.
  ///
  /// In ar, this message translates to:
  /// **'تصحيح بصمة'**
  String get reqCorrection;

  /// No description provided for @reqCorrectionSub.
  ///
  /// In ar, this message translates to:
  /// **'نسيت الحضور أو الانصراف، أو وقت خاطئ'**
  String get reqCorrectionSub;

  /// No description provided for @reqLeave.
  ///
  /// In ar, this message translates to:
  /// **'طلب إجازة'**
  String get reqLeave;

  /// No description provided for @reqLeaveSub.
  ///
  /// In ar, this message translates to:
  /// **'سنوية، مرضية، اضطرارية، بدون راتب'**
  String get reqLeaveSub;

  /// No description provided for @reqOther.
  ///
  /// In ar, this message translates to:
  /// **'طلب آخر'**
  String get reqOther;

  /// No description provided for @reqOtherSub.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة أو طلب للإدارة'**
  String get reqOtherSub;

  /// No description provided for @stepRequester.
  ///
  /// In ar, this message translates to:
  /// **'مقدم الطلب'**
  String get stepRequester;

  /// No description provided for @stepEngineer.
  ///
  /// In ar, this message translates to:
  /// **'مهندس الموقع'**
  String get stepEngineer;

  /// No description provided for @stepHr.
  ///
  /// In ar, this message translates to:
  /// **'الموارد البشرية'**
  String get stepHr;

  /// No description provided for @stepDone.
  ///
  /// In ar, this message translates to:
  /// **'تم'**
  String get stepDone;

  /// No description provided for @stepYou.
  ///
  /// In ar, this message translates to:
  /// **'أنت'**
  String get stepYou;

  /// No description provided for @stepOwner.
  ///
  /// In ar, this message translates to:
  /// **'مالك النظام'**
  String get stepOwner;

  /// No description provided for @stepRegister.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل'**
  String get stepRegister;

  /// No description provided for @stepProjectManager.
  ///
  /// In ar, this message translates to:
  /// **'مدير المشروع'**
  String get stepProjectManager;

  /// No description provided for @stepManager.
  ///
  /// In ar, this message translates to:
  /// **'المدير المباشر'**
  String get stepManager;

  /// No description provided for @reqSentSub.
  ///
  /// In ar, this message translates to:
  /// **'تقدر تتابع حالته من طلباتي'**
  String get reqSentSub;

  /// No description provided for @waitingFor.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار'**
  String get waitingFor;

  /// No description provided for @requestType.
  ///
  /// In ar, this message translates to:
  /// **'نوع الطلب'**
  String get requestType;

  /// No description provided for @followInRequests.
  ///
  /// In ar, this message translates to:
  /// **'متابعة في طلباتي'**
  String get followInRequests;

  /// No description provided for @nowSuffix.
  ///
  /// In ar, this message translates to:
  /// **'{no} • الآن'**
  String nowSuffix(Object no);

  /// No description provided for @approvalPath.
  ///
  /// In ar, this message translates to:
  /// **'مسار الموافقة'**
  String get approvalPath;

  /// No description provided for @currentRecord.
  ///
  /// In ar, this message translates to:
  /// **'السجل الحالي — {day}'**
  String currentRecord(Object day);

  /// No description provided for @missingOut.
  ///
  /// In ar, this message translates to:
  /// **'انصراف ناقص'**
  String get missingOut;

  /// No description provided for @dayLabel.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get dayLabel;

  /// No description provided for @correctionType.
  ///
  /// In ar, this message translates to:
  /// **'نوع التصحيح'**
  String get correctionType;

  /// No description provided for @corrForgotOut.
  ///
  /// In ar, this message translates to:
  /// **'نسيت الانصراف'**
  String get corrForgotOut;

  /// No description provided for @corrForgotIn.
  ///
  /// In ar, this message translates to:
  /// **'نسيت الحضور'**
  String get corrForgotIn;

  /// No description provided for @corrWrongTime.
  ///
  /// In ar, this message translates to:
  /// **'وقت خاطئ'**
  String get corrWrongTime;

  /// No description provided for @corrWrongSite.
  ///
  /// In ar, this message translates to:
  /// **'موقع خاطئ'**
  String get corrWrongSite;

  /// No description provided for @corrOutTime.
  ///
  /// In ar, this message translates to:
  /// **'وقت الانصراف الصحيح'**
  String get corrOutTime;

  /// No description provided for @corrInTime.
  ///
  /// In ar, this message translates to:
  /// **'وقت الحضور الصحيح'**
  String get corrInTime;

  /// No description provided for @corrTime.
  ///
  /// In ar, this message translates to:
  /// **'الوقت الصحيح'**
  String get corrTime;

  /// No description provided for @corrSite.
  ///
  /// In ar, this message translates to:
  /// **'الموقع الصحيح'**
  String get corrSite;

  /// No description provided for @reasonLabel.
  ///
  /// In ar, this message translates to:
  /// **'السبب'**
  String get reasonLabel;

  /// No description provided for @attachOptional.
  ///
  /// In ar, this message translates to:
  /// **'إرفاق ملف (اختياري)'**
  String get attachOptional;

  /// No description provided for @sendCorrection.
  ///
  /// In ar, this message translates to:
  /// **'إرسال طلب التصحيح'**
  String get sendCorrection;

  /// No description provided for @leaveType.
  ///
  /// In ar, this message translates to:
  /// **'نوع الإجازة'**
  String get leaveType;

  /// No description provided for @leaveAnnual.
  ///
  /// In ar, this message translates to:
  /// **'سنوية'**
  String get leaveAnnual;

  /// No description provided for @leaveSick.
  ///
  /// In ar, this message translates to:
  /// **'مرضية'**
  String get leaveSick;

  /// No description provided for @leaveEmergency.
  ///
  /// In ar, this message translates to:
  /// **'اضطرارية'**
  String get leaveEmergency;

  /// No description provided for @leaveUnpaid.
  ///
  /// In ar, this message translates to:
  /// **'بدون راتب'**
  String get leaveUnpaid;

  /// No description provided for @fromLabel.
  ///
  /// In ar, this message translates to:
  /// **'من'**
  String get fromLabel;

  /// No description provided for @toLabel.
  ///
  /// In ar, this message translates to:
  /// **'إلى'**
  String get toLabel;

  /// No description provided for @durationDays.
  ///
  /// In ar, this message translates to:
  /// **'المدة: {days} أيام'**
  String durationDays(Object days);

  /// No description provided for @expectedReturn.
  ///
  /// In ar, this message translates to:
  /// **'العودة المتوقعة: {date}'**
  String expectedReturn(Object date);

  /// No description provided for @substitute.
  ///
  /// In ar, this message translates to:
  /// **'الموظف البديل (اختياري)'**
  String get substitute;

  /// No description provided for @chooseEmployee.
  ///
  /// In ar, this message translates to:
  /// **'اختر موظفًا'**
  String get chooseEmployee;

  /// No description provided for @notesOptional.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات (اختياري)'**
  String get notesOptional;

  /// No description provided for @attachSickDoc.
  ///
  /// In ar, this message translates to:
  /// **'إرفاق مستند — مطلوب للإجازة المرضية'**
  String get attachSickDoc;

  /// No description provided for @leaveNote.
  ///
  /// In ar, this message translates to:
  /// **'بعد الاعتماد يتوقف تسجيل الحضور من التطبيق خلال أيام الإجازة، ويُطبع نموذج الإجازة بتوقيعات المعتمدين.'**
  String get leaveNote;

  /// No description provided for @sendLeave.
  ///
  /// In ar, this message translates to:
  /// **'إرسال طلب الإجازة'**
  String get sendLeave;

  /// No description provided for @leaveItemTitle.
  ///
  /// In ar, this message translates to:
  /// **'إجازة {type} — {days} أيام'**
  String leaveItemTitle(Object days, Object type);

  /// No description provided for @categoryLabel.
  ///
  /// In ar, this message translates to:
  /// **'التصنيف'**
  String get categoryLabel;

  /// No description provided for @catAdmin.
  ///
  /// In ar, this message translates to:
  /// **'شؤون إدارية'**
  String get catAdmin;

  /// No description provided for @catHousing.
  ///
  /// In ar, this message translates to:
  /// **'سكن'**
  String get catHousing;

  /// No description provided for @catTransport.
  ///
  /// In ar, this message translates to:
  /// **'مواصلات'**
  String get catTransport;

  /// No description provided for @catLetter.
  ///
  /// In ar, this message translates to:
  /// **'خطاب / شهادة'**
  String get catLetter;

  /// No description provided for @catComplaint.
  ///
  /// In ar, this message translates to:
  /// **'شكوى أو اقتراح'**
  String get catComplaint;

  /// No description provided for @catOther.
  ///
  /// In ar, this message translates to:
  /// **'أخرى'**
  String get catOther;

  /// No description provided for @subjectLabel.
  ///
  /// In ar, this message translates to:
  /// **'العنوان'**
  String get subjectLabel;

  /// No description provided for @detailsLabel.
  ///
  /// In ar, this message translates to:
  /// **'التفاصيل'**
  String get detailsLabel;

  /// No description provided for @otherNote.
  ///
  /// In ar, this message translates to:
  /// **'يصل الطلب للموارد البشرية، ويظهر في طلباتي بحالته.'**
  String get otherNote;

  /// No description provided for @activeStatus.
  ///
  /// In ar, this message translates to:
  /// **'● نشط'**
  String get activeStatus;

  /// No description provided for @readOnlyNote.
  ///
  /// In ar, this message translates to:
  /// **'البيانات للاطلاع فقط — أي تعديل يتم من الإدارة'**
  String get readOnlyNote;

  /// No description provided for @nameLabel.
  ///
  /// In ar, this message translates to:
  /// **'الاسم'**
  String get nameLabel;

  /// No description provided for @jobLabel.
  ///
  /// In ar, this message translates to:
  /// **'المهنة'**
  String get jobLabel;

  /// No description provided for @mySites.
  ///
  /// In ar, this message translates to:
  /// **'مواقعي المحددة'**
  String get mySites;

  /// No description provided for @mySitesSub.
  ///
  /// In ar, this message translates to:
  /// **'{count} مواقع يمكنك التسجيل منها'**
  String mySitesSub(Object count);

  /// No description provided for @logout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get logout;

  /// No description provided for @sitesNote.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك تسجيل الحضور والانصراف من هذه المواقع فقط. يحددها مالك النظام.'**
  String get sitesNote;

  /// No description provided for @rangeLabel.
  ///
  /// In ar, this message translates to:
  /// **'النطاق {range}'**
  String rangeLabel(Object range);

  /// No description provided for @insideNow.
  ///
  /// In ar, this message translates to:
  /// **'داخل النطاق الآن'**
  String get insideNow;

  /// No description provided for @newMessageToAdmin.
  ///
  /// In ar, this message translates to:
  /// **'✉ رسالة جديدة للإدارة'**
  String get newMessageToAdmin;

  /// No description provided for @tabLetters.
  ///
  /// In ar, this message translates to:
  /// **'خطاباتي'**
  String get tabLetters;

  /// No description provided for @tabMine.
  ///
  /// In ar, this message translates to:
  /// **'رسائلي'**
  String get tabMine;

  /// No description provided for @tabCircs.
  ///
  /// In ar, this message translates to:
  /// **'التعاميم'**
  String get tabCircs;

  /// No description provided for @composeTitle.
  ///
  /// In ar, this message translates to:
  /// **'رسالة للإدارة'**
  String get composeTitle;

  /// No description provided for @topicLabel.
  ///
  /// In ar, this message translates to:
  /// **'الموضوع'**
  String get topicLabel;

  /// No description provided for @topicHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: طلب سلفة'**
  String get topicHint;

  /// No description provided for @messageHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب رسالتك…'**
  String get messageHint;

  /// No description provided for @sendToAdmin.
  ///
  /// In ar, this message translates to:
  /// **'إرسال للإدارة'**
  String get sendToAdmin;

  /// No description provided for @msgMine.
  ///
  /// In ar, this message translates to:
  /// **'رسالة مني'**
  String get msgMine;

  /// No description provided for @msgCirc.
  ///
  /// In ar, this message translates to:
  /// **'تعميم'**
  String get msgCirc;

  /// No description provided for @msgWarn.
  ///
  /// In ar, this message translates to:
  /// **'إنذار'**
  String get msgWarn;

  /// No description provided for @msgTask.
  ///
  /// In ar, this message translates to:
  /// **'تكليف / مهمة خارجية'**
  String get msgTask;

  /// No description provided for @msgLetter.
  ///
  /// In ar, this message translates to:
  /// **'خطاب'**
  String get msgLetter;

  /// No description provided for @dueDate.
  ///
  /// In ar, this message translates to:
  /// **'موعد التنفيذ {date}'**
  String dueDate(Object date);

  /// No description provided for @meLabel.
  ///
  /// In ar, this message translates to:
  /// **'أنا'**
  String get meLabel;

  /// No description provided for @adminLabel.
  ///
  /// In ar, this message translates to:
  /// **'الإدارة'**
  String get adminLabel;

  /// No description provided for @replyHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب ردك…'**
  String get replyHint;

  /// No description provided for @send.
  ///
  /// In ar, this message translates to:
  /// **'إرسال'**
  String get send;

  /// No description provided for @sendReply.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الرد'**
  String get sendReply;

  /// No description provided for @acknowledge.
  ///
  /// In ar, this message translates to:
  /// **'تم الاطلاع'**
  String get acknowledge;

  /// No description provided for @yourReply.
  ///
  /// In ar, this message translates to:
  /// **'💬 ردك: {text}'**
  String yourReply(Object text);

  /// No description provided for @writeReplyFirst.
  ///
  /// In ar, this message translates to:
  /// **'اكتب الرد أولًا'**
  String get writeReplyFirst;

  /// No description provided for @sentOk.
  ///
  /// In ar, this message translates to:
  /// **'تم الإرسال ✓'**
  String get sentOk;

  /// No description provided for @replySentToAdmin.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال ردك للإدارة ✓'**
  String get replySentToAdmin;

  /// No description provided for @ackToast.
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل الاطلاع'**
  String get ackToast;

  /// No description provided for @writeSubjectBody.
  ///
  /// In ar, this message translates to:
  /// **'اكتب الموضوع والرسالة'**
  String get writeSubjectBody;

  /// No description provided for @messageSentToAdmin.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال رسالتك للإدارة ✓'**
  String get messageSentToAdmin;

  /// No description provided for @adminReplied.
  ///
  /// In ar, this message translates to:
  /// **'ردت الإدارة على رسالتك'**
  String get adminReplied;

  /// No description provided for @nowWord.
  ///
  /// In ar, this message translates to:
  /// **'الآن'**
  String get nowWord;

  /// No description provided for @teamTitle.
  ///
  /// In ar, this message translates to:
  /// **'فريقي'**
  String get teamTitle;

  /// No description provided for @teamWithMe.
  ///
  /// In ar, this message translates to:
  /// **'{count} معي'**
  String teamWithMe(Object count);

  /// No description provided for @teamNote.
  ///
  /// In ar, this message translates to:
  /// **'حدد الموظفين اللي معاك. يظهرون أولًا ومحددين تلقائيًا في التسجيل اليدوي ورفع الإضافيات.'**
  String get teamNote;

  /// No description provided for @searchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث بالاسم أو الكود'**
  String get searchHint;

  /// No description provided for @segWithMe.
  ///
  /// In ar, this message translates to:
  /// **'معي'**
  String get segWithMe;

  /// No description provided for @segAllEmployees.
  ///
  /// In ar, this message translates to:
  /// **'كل الموظفين'**
  String get segAllEmployees;

  /// No description provided for @withMeToggle.
  ///
  /// In ar, this message translates to:
  /// **'✓ معي'**
  String get withMeToggle;

  /// No description provided for @addToggle.
  ///
  /// In ar, this message translates to:
  /// **'+ إضافة'**
  String get addToggle;

  /// No description provided for @saveTeam.
  ///
  /// In ar, this message translates to:
  /// **'حفظ الفريق'**
  String get saveTeam;

  /// No description provided for @teamSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ الفريق'**
  String teamSaved(Object count);

  /// No description provided for @engPunchCaption.
  ///
  /// In ar, this message translates to:
  /// **'بصمتي — وردية اليوم'**
  String get engPunchCaption;

  /// No description provided for @teamToday.
  ///
  /// In ar, this message translates to:
  /// **'فريقي اليوم'**
  String get teamToday;

  /// No description provided for @teamTodaySub.
  ///
  /// In ar, this message translates to:
  /// **'{count} موظفين معي • {site}'**
  String teamTodaySub(Object count, Object site);

  /// No description provided for @editTeam.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الفريق'**
  String get editTeam;

  /// No description provided for @quickActions.
  ///
  /// In ar, this message translates to:
  /// **'إجراءات سريعة'**
  String get quickActions;

  /// No description provided for @tileManual.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل حضور يدوي'**
  String get tileManual;

  /// No description provided for @tileManualSub.
  ///
  /// In ar, this message translates to:
  /// **'بصورة إثبات'**
  String get tileManualSub;

  /// No description provided for @tileExtras.
  ///
  /// In ar, this message translates to:
  /// **'رفع الإضافيات'**
  String get tileExtras;

  /// No description provided for @tileExtrasSub.
  ///
  /// In ar, this message translates to:
  /// **'جمعة أو مناسبة'**
  String get tileExtrasSub;

  /// No description provided for @tileRental.
  ///
  /// In ar, this message translates to:
  /// **'تحضير الإيجارات'**
  String get tileRental;

  /// No description provided for @tileRentalSub.
  ///
  /// In ar, this message translates to:
  /// **'من تاريخ إلى تاريخ'**
  String get tileRentalSub;

  /// No description provided for @tileStop.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف عامل إيجاري'**
  String get tileStop;

  /// No description provided for @tileStopSub.
  ///
  /// In ar, this message translates to:
  /// **'طلب إيقاف للاعتماد'**
  String get tileStopSub;

  /// No description provided for @tileTeamSub.
  ///
  /// In ar, this message translates to:
  /// **'حدد الموظفين معك'**
  String get tileTeamSub;

  /// No description provided for @tileMyRequestsSub.
  ///
  /// In ar, this message translates to:
  /// **'متابعة الاعتمادات'**
  String get tileMyRequestsSub;

  /// No description provided for @tileSafety.
  ///
  /// In ar, this message translates to:
  /// **'طلب سيفتي'**
  String get tileSafety;

  /// No description provided for @tileSafetySub.
  ///
  /// In ar, this message translates to:
  /// **'مهمات سلامة للموظفين'**
  String get tileSafetySub;

  /// No description provided for @tileEquip.
  ///
  /// In ar, this message translates to:
  /// **'المعدات'**
  String get tileEquip;

  /// No description provided for @tileEquipSub.
  ///
  /// In ar, this message translates to:
  /// **'تحميل معدات على الموقع'**
  String get tileEquipSub;

  /// No description provided for @tileMessages.
  ///
  /// In ar, this message translates to:
  /// **'الرسائل'**
  String get tileMessages;

  /// No description provided for @tileMessagesSub.
  ///
  /// In ar, this message translates to:
  /// **'خطابات وتكليفات وتعاميم'**
  String get tileMessagesSub;

  /// No description provided for @chooseEmployees.
  ///
  /// In ar, this message translates to:
  /// **'اختر الموظفين'**
  String get chooseEmployees;

  /// No description provided for @chooseEmployeesSub.
  ///
  /// In ar, this message translates to:
  /// **'فريقك محدد تلقائيًا — ويمكنك اختيار أي موظف من الشركة'**
  String get chooseEmployeesSub;

  /// No description provided for @segMyTeam.
  ///
  /// In ar, this message translates to:
  /// **'فريقي ({count})'**
  String segMyTeam(Object count);

  /// No description provided for @noEmployeeSelected.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم اختيار موظف'**
  String get noEmployeeSelected;

  /// No description provided for @movementDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الحركة'**
  String get movementDetails;

  /// No description provided for @movementType.
  ///
  /// In ar, this message translates to:
  /// **'نوع الحركة'**
  String get movementType;

  /// No description provided for @mvIn.
  ///
  /// In ar, this message translates to:
  /// **'حضور'**
  String get mvIn;

  /// No description provided for @mvOut.
  ///
  /// In ar, this message translates to:
  /// **'انصراف'**
  String get mvOut;

  /// No description provided for @mvBoth.
  ///
  /// In ar, this message translates to:
  /// **'الاثنان'**
  String get mvBoth;

  /// No description provided for @dateTime.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ والوقت'**
  String get dateTime;

  /// No description provided for @rsPhone.
  ///
  /// In ar, this message translates to:
  /// **'عطل الجوال'**
  String get rsPhone;

  /// No description provided for @rsNoNet.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد إنترنت'**
  String get rsNoNet;

  /// No description provided for @rsGps.
  ///
  /// In ar, this message translates to:
  /// **'خطأ في الموقع'**
  String get rsGps;

  /// No description provided for @rsNoSmart.
  ///
  /// In ar, this message translates to:
  /// **'لا يملك جوالًا ذكيًا'**
  String get rsNoSmart;

  /// No description provided for @rsWindow.
  ///
  /// In ar, this message translates to:
  /// **'انتهاء نافذة البصمة'**
  String get rsWindow;

  /// No description provided for @manualNotesHint.
  ///
  /// In ar, this message translates to:
  /// **'مثلًا: جوال الموظف مكسور، حضر مع الفريق'**
  String get manualNotesHint;

  /// No description provided for @photoProof.
  ///
  /// In ar, this message translates to:
  /// **'صورة الإثبات'**
  String get photoProof;

  /// No description provided for @photoNote.
  ///
  /// In ar, this message translates to:
  /// **'صورة الإثبات مفعّلة من مالك النظام. التقط صورة تُظهر الموظف في مكان العمل.'**
  String get photoNote;

  /// No description provided for @photoTaken.
  ///
  /// In ar, this message translates to:
  /// **'تم التقاط الصورة — مع الوقت وموقع جوالك'**
  String get photoTaken;

  /// No description provided for @takePhoto.
  ///
  /// In ar, this message translates to:
  /// **'التقاط الصورة'**
  String get takePhoto;

  /// No description provided for @reviewSend.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة وإرسال'**
  String get reviewSend;

  /// No description provided for @employeesLabel.
  ///
  /// In ar, this message translates to:
  /// **'الموظفون'**
  String get employeesLabel;

  /// No description provided for @movementLabel.
  ///
  /// In ar, this message translates to:
  /// **'الحركة'**
  String get movementLabel;

  /// No description provided for @timeLabel.
  ///
  /// In ar, this message translates to:
  /// **'الوقت'**
  String get timeLabel;

  /// No description provided for @photoVisible.
  ///
  /// In ar, this message translates to:
  /// **'تظهر للمعتمدين فقط'**
  String get photoVisible;

  /// No description provided for @approvalPathOwner.
  ///
  /// In ar, this message translates to:
  /// **'مسار الاعتماد (يحدده المالك)'**
  String get approvalPathOwner;

  /// No description provided for @stepUpload.
  ///
  /// In ar, this message translates to:
  /// **'أنت\nرفع'**
  String get stepUpload;

  /// No description provided for @stepOwnerTwo.
  ///
  /// In ar, this message translates to:
  /// **'مالك\nالنظام'**
  String get stepOwnerTwo;

  /// No description provided for @stepRecordAttendance.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل\nالحضور'**
  String get stepRecordAttendance;

  /// No description provided for @next.
  ///
  /// In ar, this message translates to:
  /// **'التالي'**
  String get next;

  /// No description provided for @sendForApproval.
  ///
  /// In ar, this message translates to:
  /// **'إرسال للاعتماد'**
  String get sendForApproval;

  /// No description provided for @sentForApproval.
  ///
  /// In ar, this message translates to:
  /// **'أُرسل للاعتماد'**
  String get sentForApproval;

  /// No description provided for @notCountedUntil.
  ///
  /// In ar, this message translates to:
  /// **'لا يُحتسب الحضور قبل الاعتماد النهائي'**
  String get notCountedUntil;

  /// No description provided for @manualItemTitle.
  ///
  /// In ar, this message translates to:
  /// **'حضور يدوي — {count} موظف'**
  String manualItemTitle(Object count);

  /// No description provided for @segFriday.
  ///
  /// In ar, this message translates to:
  /// **'جمعة'**
  String get segFriday;

  /// No description provided for @segOccasion.
  ///
  /// In ar, this message translates to:
  /// **'مناسبة'**
  String get segOccasion;

  /// No description provided for @segHours.
  ///
  /// In ar, this message translates to:
  /// **'ساعات'**
  String get segHours;

  /// No description provided for @chooseSite.
  ///
  /// In ar, this message translates to:
  /// **'اختر الموقع'**
  String get chooseSite;

  /// No description provided for @employeesSelected.
  ///
  /// In ar, this message translates to:
  /// **'الموظفون — تم تحديد {count}'**
  String employeesSelected(Object count);

  /// No description provided for @totalHours.
  ///
  /// In ar, this message translates to:
  /// **' • إجمالي {hours} ساعة'**
  String totalHours(Object hours);

  /// No description provided for @selectMyTeam.
  ///
  /// In ar, this message translates to:
  /// **'تحديد فريقي'**
  String get selectMyTeam;

  /// No description provided for @hoursValue.
  ///
  /// In ar, this message translates to:
  /// **'{hours} س'**
  String hoursValue(Object hours);

  /// No description provided for @extrasNote.
  ///
  /// In ar, this message translates to:
  /// **'يمر بسلسلة اعتماد الإضافيات: مدير المشروع ← المالك. لا يُسمح بتكرار نفس الموظف لنفس اليوم.'**
  String get extrasNote;

  /// No description provided for @submitExtras.
  ///
  /// In ar, this message translates to:
  /// **'رفع الإضافي — {count} موظفين'**
  String submitExtras(Object count);

  /// No description provided for @chooseSiteFirst.
  ///
  /// In ar, this message translates to:
  /// **'اختر الموقع أولًا'**
  String get chooseSiteFirst;

  /// No description provided for @extrasSent.
  ///
  /// In ar, this message translates to:
  /// **'تم رفع الإضافي'**
  String get extrasSent;

  /// No description provided for @extrasSentSub.
  ///
  /// In ar, this message translates to:
  /// **'{kind} — {site} — بانتظار الاعتماد'**
  String extrasSentSub(Object kind, Object site);

  /// No description provided for @extrasItemTitle.
  ///
  /// In ar, this message translates to:
  /// **'إضافي {kind} — {count} موظفين'**
  String extrasItemTitle(Object count, Object kind);

  /// No description provided for @periodDays.
  ///
  /// In ar, this message translates to:
  /// **'الفترة: {days} أيام'**
  String periodDays(Object days);

  /// No description provided for @changePeriod.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الفترة'**
  String get changePeriod;

  /// No description provided for @presentOf.
  ///
  /// In ar, this message translates to:
  /// **'حاضر {n} من {total} — {days} يومًا'**
  String presentOf(Object days, Object n, Object total);

  /// No description provided for @selectAll.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الكل'**
  String get selectAll;

  /// No description provided for @submitRental.
  ///
  /// In ar, this message translates to:
  /// **'رفع التحضير للاعتماد'**
  String get submitRental;

  /// No description provided for @dupWarning.
  ///
  /// In ar, this message translates to:
  /// **'⚠ محضّر في موقع آخر يوم {date}'**
  String dupWarning(Object date);

  /// No description provided for @workerDays.
  ///
  /// In ar, this message translates to:
  /// **'{job} • {days} أيام'**
  String workerDays(Object days, Object job);

  /// No description provided for @dupToast.
  ///
  /// In ar, this message translates to:
  /// **'⚠ لا يمكن تحضير العامل مرتين لنفس التاريخ — محضّر في {site} يوم {date}'**
  String dupToast(Object date, Object site);

  /// No description provided for @rentalSentToast.
  ///
  /// In ar, this message translates to:
  /// **'رُفع تحضير {range} لاعتماد مدير المشروع'**
  String rentalSentToast(Object range);

  /// No description provided for @calHintStart.
  ///
  /// In ar, this message translates to:
  /// **'اضغط يوم البداية ثم يوم النهاية'**
  String get calHintStart;

  /// No description provided for @calHintEnd.
  ///
  /// In ar, this message translates to:
  /// **'اختر يوم النهاية'**
  String get calHintEnd;

  /// No description provided for @calHintRange.
  ///
  /// In ar, this message translates to:
  /// **'من {from} إلى {to} — {days} أيام'**
  String calHintRange(Object days, Object from, Object to);

  /// No description provided for @confirmPeriod.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الفترة'**
  String get confirmPeriod;

  /// No description provided for @calWeekdays.
  ///
  /// In ar, this message translates to:
  /// **'س,ح,ن,ث,ر,خ,ج'**
  String get calWeekdays;

  /// No description provided for @workerLabel.
  ///
  /// In ar, this message translates to:
  /// **'العامل'**
  String get workerLabel;

  /// No description provided for @stopDate.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ الإيقاف'**
  String get stopDate;

  /// No description provided for @stopReason.
  ///
  /// In ar, this message translates to:
  /// **'سبب الإيقاف'**
  String get stopReason;

  /// No description provided for @stNoNeed.
  ///
  /// In ar, this message translates to:
  /// **'عدم الحاجة'**
  String get stNoNeed;

  /// No description provided for @stWorkerRequest.
  ///
  /// In ar, this message translates to:
  /// **'طلب العامل'**
  String get stWorkerRequest;

  /// No description provided for @stDiscipline.
  ///
  /// In ar, this message translates to:
  /// **'عدم الانضباط'**
  String get stDiscipline;

  /// No description provided for @stopNote.
  ///
  /// In ar, this message translates to:
  /// **'بعد الاعتماد يظهر العامل متوقفًا في مسير الشهر، ويتاح للمالك تصفية حسابه بالكامل.'**
  String get stopNote;

  /// No description provided for @stepOwnerShort.
  ///
  /// In ar, this message translates to:
  /// **'المالك'**
  String get stepOwnerShort;

  /// No description provided for @sendStop.
  ///
  /// In ar, this message translates to:
  /// **'إرسال طلب الإيقاف'**
  String get sendStop;

  /// No description provided for @stopSentToast.
  ///
  /// In ar, this message translates to:
  /// **'أُرسل طلب إيقاف {name} لاعتماد مدير المشروع'**
  String stopSentToast(Object name);

  /// No description provided for @forWhom.
  ///
  /// In ar, this message translates to:
  /// **'لمن الطلب؟'**
  String get forWhom;

  /// No description provided for @forWhomSub.
  ///
  /// In ar, this message translates to:
  /// **'اختر الموظفين — تقدر تختار أكثر من شخص'**
  String get forWhomSub;

  /// No description provided for @segRentalLabor.
  ///
  /// In ar, this message translates to:
  /// **'عمالة إيجارية'**
  String get segRentalLabor;

  /// No description provided for @itemsNeeded.
  ///
  /// In ar, this message translates to:
  /// **'الأصناف المطلوبة'**
  String get itemsNeeded;

  /// No description provided for @itemsNeededSub.
  ///
  /// In ar, this message translates to:
  /// **'اختر لكل شخص حتى 3 أصناف'**
  String get itemsNeededSub;

  /// No description provided for @pickCount.
  ///
  /// In ar, this message translates to:
  /// **'{n} / 3'**
  String pickCount(Object n);

  /// No description provided for @chooseSize.
  ///
  /// In ar, this message translates to:
  /// **'{group} — اختر المقاس'**
  String chooseSize(Object group);

  /// No description provided for @chooseKind.
  ///
  /// In ar, this message translates to:
  /// **'{group} — اختر النوع'**
  String chooseKind(Object group);

  /// No description provided for @recentWarnHint.
  ///
  /// In ar, this message translates to:
  /// **'⚠ استلم نفس الصنف خلال آخر 3 أشهر — القرار للمالك'**
  String get recentWarnHint;

  /// No description provided for @maxItems.
  ///
  /// In ar, this message translates to:
  /// **'الحد الأقصى 3 أصناف لكل شخص'**
  String get maxItems;

  /// No description provided for @reviewRequest.
  ///
  /// In ar, this message translates to:
  /// **'مراجعة الطلب'**
  String get reviewRequest;

  /// No description provided for @receivedWarn.
  ///
  /// In ar, this message translates to:
  /// **'استلم {item} قبل {days} يومًا ({date}) — أقل من 3 أشهر. القرار للمالك.'**
  String receivedWarn(Object date, Object days, Object item);

  /// No description provided for @stockTotal.
  ///
  /// In ar, this message translates to:
  /// **'إجمالي الصرف من المخزون'**
  String get stockTotal;

  /// No description provided for @stockChip.
  ///
  /// In ar, this message translates to:
  /// **'{item} × {qty} (المتاح {stock})'**
  String stockChip(Object item, Object qty, Object stock);

  /// No description provided for @safetyNote.
  ///
  /// In ar, this message translates to:
  /// **'المالك يوافق أو يرفض لكل موظف. بعد الموافقة يُسجَّل الصرف في صفحة السيفتي ويُخصم من المخزون تلقائيًا.'**
  String get safetyNote;

  /// No description provided for @stepIssue.
  ///
  /// In ar, this message translates to:
  /// **'الصرف والخصم'**
  String get stepIssue;

  /// No description provided for @nextWithCount.
  ///
  /// In ar, this message translates to:
  /// **'التالي — {count} موظفين'**
  String nextWithCount(Object count);

  /// No description provided for @pickItemEach.
  ///
  /// In ar, this message translates to:
  /// **'اختر صنفًا لكل شخص'**
  String get pickItemEach;

  /// No description provided for @sendToOwner.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الطلب للمالك'**
  String get sendToOwner;

  /// No description provided for @safetySent.
  ///
  /// In ar, this message translates to:
  /// **'أُرسل طلب السيفتي'**
  String get safetySent;

  /// No description provided for @safetySentSub.
  ///
  /// In ar, this message translates to:
  /// **'لا يُخصم من المخزون قبل موافقة المالك'**
  String get safetySentSub;

  /// No description provided for @safetyItemTitle.
  ///
  /// In ar, this message translates to:
  /// **'طلب سيفتي — {count} موظفين'**
  String safetyItemTitle(Object count);

  /// No description provided for @equipTitle.
  ///
  /// In ar, this message translates to:
  /// **'معدات المواقع'**
  String get equipTitle;

  /// No description provided for @pickSiteStep.
  ///
  /// In ar, this message translates to:
  /// **'1. اختر الموقع (من مواقعنا)'**
  String get pickSiteStep;

  /// No description provided for @onSiteNow.
  ///
  /// In ar, this message translates to:
  /// **'على هذا الموقع الآن'**
  String get onSiteNow;

  /// No description provided for @loadNewStep.
  ///
  /// In ar, this message translates to:
  /// **'2. حمّل معدات جديدة على الموقع'**
  String get loadNewStep;

  /// No description provided for @fromDate.
  ///
  /// In ar, this message translates to:
  /// **'من تاريخ'**
  String get fromDate;

  /// No description provided for @loadButton.
  ///
  /// In ar, this message translates to:
  /// **'تحميل {count} على {site}'**
  String loadButton(Object count, Object site);

  /// No description provided for @chooseEquipFirst.
  ///
  /// In ar, this message translates to:
  /// **'اختر المعدات أولًا'**
  String get chooseEquipFirst;

  /// No description provided for @equipNote.
  ///
  /// In ar, this message translates to:
  /// **'المعدات اللي بتحمّلها بتظهر للإدارة في الداشبورد ← المعدات ← تسجيلات المهندسين، وتتحسب تكلفتها على الموقع.'**
  String get equipNote;

  /// No description provided for @working.
  ///
  /// In ar, this message translates to:
  /// **'تعمل'**
  String get working;

  /// No description provided for @broken.
  ///
  /// In ar, this message translates to:
  /// **'عطل'**
  String get broken;

  /// No description provided for @reportFault.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل عطل'**
  String get reportFault;

  /// No description provided for @markFixed.
  ///
  /// In ar, this message translates to:
  /// **'تم الإصلاح'**
  String get markFixed;

  /// No description provided for @releaseEquip.
  ///
  /// In ar, this message translates to:
  /// **'إنهاء / إرجاع من الموقع'**
  String get releaseEquip;

  /// No description provided for @equipSince.
  ///
  /// In ar, this message translates to:
  /// **'{code} • منذ {date}'**
  String equipSince(Object code, Object date);

  /// No description provided for @equipAvailable.
  ///
  /// In ar, this message translates to:
  /// **'{code} • متاحة'**
  String equipAvailable(Object code);

  /// No description provided for @noEquipOnSite.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد معدات على هذا الموقع'**
  String get noEquipOnSite;

  /// No description provided for @allEquipLoaded.
  ///
  /// In ar, this message translates to:
  /// **'كل المعدات محمّلة على مواقع'**
  String get allEquipLoaded;

  /// No description provided for @faultToast.
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل العطل — وصل للإدارة'**
  String get faultToast;

  /// No description provided for @fixedToast.
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل الإصلاح'**
  String get fixedToast;

  /// No description provided for @releasedToast.
  ///
  /// In ar, this message translates to:
  /// **'تم إنهاء المعدة من الموقع'**
  String get releasedToast;

  /// No description provided for @loadedToast.
  ///
  /// In ar, this message translates to:
  /// **'تم تحميل {count} معدة على {site} ✓'**
  String loadedToast(Object count, Object site);

  /// No description provided for @permissionsBy.
  ///
  /// In ar, this message translates to:
  /// **'صلاحياتك يحددها مالك النظام'**
  String get permissionsBy;

  /// No description provided for @availableActions.
  ///
  /// In ar, this message translates to:
  /// **'إجراءات متاحة لك'**
  String get availableActions;

  /// No description provided for @permAllowed.
  ///
  /// In ar, this message translates to:
  /// **'✓ {name}'**
  String permAllowed(Object name);

  /// No description provided for @permDenied.
  ///
  /// In ar, this message translates to:
  /// **'✕ {name}'**
  String permDenied(Object name);

  /// No description provided for @tileSafetyWorkersSub.
  ///
  /// In ar, this message translates to:
  /// **'مهمات سلامة للعمال'**
  String get tileSafetyWorkersSub;

  /// No description provided for @locationErrorTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحديد الموقع'**
  String get locationErrorTitle;

  /// No description provided for @locationDenied.
  ///
  /// In ar, this message translates to:
  /// **'اسمح للتطبيق بالوصول لموقعك علشان تسجل الحضور'**
  String get locationDenied;

  /// No description provided for @locationDeniedForever.
  ///
  /// In ar, this message translates to:
  /// **'صلاحية الموقع مرفوضة — فعّلها من الإعدادات'**
  String get locationDeniedForever;

  /// No description provided for @locationServiceOff.
  ///
  /// In ar, this message translates to:
  /// **'خدمة الموقع (GPS) مقفولة — شغّلها وحاول تاني'**
  String get locationServiceOff;

  /// No description provided for @locationTimeout.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحديد موقعك — جرّب في مكان مفتوح وحاول تاني'**
  String get locationTimeout;

  /// No description provided for @locationMocked.
  ///
  /// In ar, this message translates to:
  /// **'تم اكتشاف موقع وهمي — أوقف تطبيقات تغيير الموقع'**
  String get locationMocked;

  /// No description provided for @retry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retry;

  /// No description provided for @openSettings.
  ///
  /// In ar, this message translates to:
  /// **'فتح الإعدادات'**
  String get openSettings;

  /// No description provided for @accuracyLabel.
  ///
  /// In ar, this message translates to:
  /// **'دقة ±{m} م'**
  String accuracyLabel(Object m);

  /// No description provided for @kmShort.
  ///
  /// In ar, this message translates to:
  /// **'{value} كم'**
  String kmShort(Object value);

  /// No description provided for @demoAccounts.
  ///
  /// In ar, this message translates to:
  /// **'حسابات تجريبية (للمعاينة)'**
  String get demoAccounts;

  /// No description provided for @roleEmployee.
  ///
  /// In ar, this message translates to:
  /// **'موظف'**
  String get roleEmployee;

  /// No description provided for @roleEngineer.
  ///
  /// In ar, this message translates to:
  /// **'مهندس موقع'**
  String get roleEngineer;

  /// No description provided for @roleSupervisor.
  ///
  /// In ar, this message translates to:
  /// **'مراقب عمال'**
  String get roleSupervisor;

  /// No description provided for @loginRequired.
  ///
  /// In ar, this message translates to:
  /// **'أدخل اسم المستخدم وكلمة المرور'**
  String get loginRequired;

  /// No description provided for @dashboardAccount.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحساب خاص بلوحة التحكم وليس تطبيق الجوال'**
  String get dashboardAccount;

  /// No description provided for @passwordHint.
  ///
  /// In ar, this message translates to:
  /// **'أدخل كلمة المرور'**
  String get passwordHint;

  /// No description provided for @userHint.
  ///
  /// In ar, this message translates to:
  /// **'رقم الحساب أو البريد الإلكتروني'**
  String get userHint;

  /// No description provided for @changePasswordTitle.
  ///
  /// In ar, this message translates to:
  /// **'تغيير كلمة المرور'**
  String get changePasswordTitle;

  /// No description provided for @changePasswordSub.
  ///
  /// In ar, this message translates to:
  /// **'يجب تغيير كلمة المرور قبل المتابعة'**
  String get changePasswordSub;

  /// No description provided for @currentPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الحالية'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الجديدة'**
  String get newPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور'**
  String get confirmPassword;

  /// No description provided for @passwordsMismatch.
  ///
  /// In ar, this message translates to:
  /// **'كلمتا المرور غير متطابقتين'**
  String get passwordsMismatch;

  /// No description provided for @passwordTooShort.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور 6 أحرف على الأقل'**
  String get passwordTooShort;

  /// No description provided for @save.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get save;

  /// No description provided for @resetCode.
  ///
  /// In ar, this message translates to:
  /// **'رمز الاستعادة'**
  String get resetCode;

  /// No description provided for @resetCodeHint.
  ///
  /// In ar, this message translates to:
  /// **'الرمز المرسل إليك'**
  String get resetCodeHint;

  /// No description provided for @sendCode.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الرمز'**
  String get sendCode;

  /// No description provided for @resetPassword.
  ///
  /// In ar, this message translates to:
  /// **'تعيين كلمة المرور'**
  String get resetPassword;

  /// No description provided for @passwordChanged.
  ///
  /// In ar, this message translates to:
  /// **'تم تغيير كلمة المرور'**
  String get passwordChanged;

  /// No description provided for @identifierLabel.
  ///
  /// In ar, this message translates to:
  /// **'رقم الحساب أو البريد'**
  String get identifierLabel;

  /// No description provided for @codeSent.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال رمز الاستعادة'**
  String get codeSent;

  /// No description provided for @greetingMorning.
  ///
  /// In ar, this message translates to:
  /// **'صباح الخير'**
  String get greetingMorning;

  /// No description provided for @loadError.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تحميل البيانات'**
  String get loadError;

  /// No description provided for @emptyList.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد بيانات بعد'**
  String get emptyList;

  /// No description provided for @noShiftToday.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد وردية اليوم'**
  String get noShiftToday;

  /// No description provided for @shiftOfDay.
  ///
  /// In ar, this message translates to:
  /// **'وردية اليوم — {date}'**
  String shiftOfDay(Object date);

  /// No description provided for @shiftEndsNextDay.
  ///
  /// In ar, this message translates to:
  /// **'تنتهي صباح {day}'**
  String shiftEndsNextDay(Object day);

  /// No description provided for @graceChip.
  ///
  /// In ar, this message translates to:
  /// **'سماح {value}'**
  String graceChip(Object value);

  /// No description provided for @windowChip.
  ///
  /// In ar, this message translates to:
  /// **'نافذة البصمة {value}'**
  String windowChip(Object value);

  /// No description provided for @lateByLabel.
  ///
  /// In ar, this message translates to:
  /// **' — متأخر '**
  String get lateByLabel;

  /// No description provided for @shiftDoneToday.
  ///
  /// In ar, this message translates to:
  /// **'أنهيت ورديتك اليوم — {value}'**
  String shiftDoneToday(Object value);

  /// No description provided for @workedLabel.
  ///
  /// In ar, this message translates to:
  /// **'مدة العمل: '**
  String get workedLabel;

  /// No description provided for @stWaiting.
  ///
  /// In ar, this message translates to:
  /// **'لم يسجّل'**
  String get stWaiting;

  /// No description provided for @stPresent.
  ///
  /// In ar, this message translates to:
  /// **'حاضر'**
  String get stPresent;

  /// No description provided for @stLate.
  ///
  /// In ar, this message translates to:
  /// **'متأخر'**
  String get stLate;

  /// No description provided for @stAbsent.
  ///
  /// In ar, this message translates to:
  /// **'غائب'**
  String get stAbsent;

  /// No description provided for @stLeave.
  ///
  /// In ar, this message translates to:
  /// **'إجازة'**
  String get stLeave;

  /// No description provided for @stOff.
  ///
  /// In ar, this message translates to:
  /// **'راحة'**
  String get stOff;

  /// No description provided for @stCheckedIn.
  ///
  /// In ar, this message translates to:
  /// **'في العمل'**
  String get stCheckedIn;

  /// No description provided for @stManual.
  ///
  /// In ar, this message translates to:
  /// **'يدوي'**
  String get stManual;

  /// No description provided for @teamNoteApi.
  ///
  /// In ar, this message translates to:
  /// **'فريقك حسب المواقع المسندة لك، مع حالة حضور كل موظف اليوم.'**
  String get teamNoteApi;

  /// No description provided for @teamCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} موظف'**
  String teamCount(Object count);

  /// No description provided for @sitesLine.
  ///
  /// In ar, this message translates to:
  /// **'مواقعي: {names}'**
  String sitesLine(Object names);

  /// No description provided for @viewAll.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل'**
  String get viewAll;

  /// No description provided for @chk_active.
  ///
  /// In ar, this message translates to:
  /// **'موظف نشط'**
  String get chk_active;

  /// No description provided for @chk_shift.
  ///
  /// In ar, this message translates to:
  /// **'وردية محددة'**
  String get chk_shift;

  /// No description provided for @chk_leave.
  ///
  /// In ar, this message translates to:
  /// **'ليس في إجازة'**
  String get chk_leave;

  /// No description provided for @chk_workingDay.
  ///
  /// In ar, this message translates to:
  /// **'يوم عمل'**
  String get chk_workingDay;

  /// No description provided for @chk_window.
  ///
  /// In ar, this message translates to:
  /// **'داخل نافذة البصمة'**
  String get chk_window;

  /// No description provided for @chk_range.
  ///
  /// In ar, this message translates to:
  /// **'داخل نطاق الموقع'**
  String get chk_range;

  /// No description provided for @chk_sequence.
  ///
  /// In ar, this message translates to:
  /// **'غير مكرر'**
  String get chk_sequence;

  /// No description provided for @chk_device.
  ///
  /// In ar, this message translates to:
  /// **'الجهاز مفعّل'**
  String get chk_device;

  /// No description provided for @checkingGate.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ التحقق من شروط البصمة…'**
  String get checkingGate;

  /// No description provided for @blockedTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن تسجيل البصمة الآن'**
  String get blockedTitle;

  /// No description provided for @selfieNeeded.
  ///
  /// In ar, this message translates to:
  /// **'التقط صورة سيلفي لتوثيق البصمة'**
  String get selfieNeeded;

  /// No description provided for @lateStatus.
  ///
  /// In ar, this message translates to:
  /// **'متأخر {value}'**
  String lateStatus(Object value);

  /// No description provided for @onTimeStatus.
  ///
  /// In ar, this message translates to:
  /// **'في الوقت'**
  String get onTimeStatus;

  /// No description provided for @workedTotal.
  ///
  /// In ar, this message translates to:
  /// **'مدة العمل {value}'**
  String workedTotal(Object value);

  /// No description provided for @siteRangeLine.
  ///
  /// In ar, this message translates to:
  /// **'{site} — النطاق {range}'**
  String siteRangeLine(Object site, Object range);

  /// No description provided for @unavailableTitle.
  ///
  /// In ar, this message translates to:
  /// **'الخدمة غير متاحة حالياً'**
  String get unavailableTitle;

  /// No description provided for @unavailableSub.
  ///
  /// In ar, this message translates to:
  /// **'سيتم تفعيل هذه الخدمة قريباً.'**
  String get unavailableSub;

  /// No description provided for @filterCancelled.
  ///
  /// In ar, this message translates to:
  /// **'ملغى'**
  String get filterCancelled;

  /// No description provided for @cancelRequest.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الطلب'**
  String get cancelRequest;

  /// No description provided for @cancelRequestAsk.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد إلغاء هذا الطلب؟'**
  String get cancelRequestAsk;

  /// No description provided for @requestCancelled.
  ///
  /// In ar, this message translates to:
  /// **'تم إلغاء الطلب'**
  String get requestCancelled;

  /// No description provided for @requestDetails.
  ///
  /// In ar, this message translates to:
  /// **'تفاصيل الطلب'**
  String get requestDetails;

  /// No description provided for @siteNone.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد موقع'**
  String get siteNone;

  /// No description provided for @reqManualTile.
  ///
  /// In ar, this message translates to:
  /// **'حضور يدوي لفريقك'**
  String get reqManualTile;

  /// No description provided for @reqManualSub.
  ///
  /// In ar, this message translates to:
  /// **'سجّل حضور/انصراف موظفين تعذّر عليهم البصمة'**
  String get reqManualSub;

  /// No description provided for @rsExternal.
  ///
  /// In ar, this message translates to:
  /// **'مهمة خارجية'**
  String get rsExternal;

  /// No description provided for @rsTraining.
  ///
  /// In ar, this message translates to:
  /// **'تدريب'**
  String get rsTraining;

  /// No description provided for @rsPermission.
  ///
  /// In ar, this message translates to:
  /// **'استئذان'**
  String get rsPermission;

  /// No description provided for @chooseDate.
  ///
  /// In ar, this message translates to:
  /// **'اختر التاريخ'**
  String get chooseDate;

  /// No description provided for @confirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد'**
  String get confirm;

  /// No description provided for @settingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get settingsTitle;

  /// No description provided for @languageLabel.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get languageLabel;

  /// No description provided for @languageValue.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get languageValue;

  /// No description provided for @darkMode.
  ///
  /// In ar, this message translates to:
  /// **'الوضع الداكن'**
  String get darkMode;

  /// No description provided for @departmentLabel.
  ///
  /// In ar, this message translates to:
  /// **'القسم'**
  String get departmentLabel;

  /// No description provided for @custodyTitle.
  ///
  /// In ar, this message translates to:
  /// **'العهدة'**
  String get custodyTitle;

  /// No description provided for @documentsTitle.
  ///
  /// In ar, this message translates to:
  /// **'المستندات'**
  String get documentsTitle;

  /// No description provided for @docExpiry.
  ///
  /// In ar, this message translates to:
  /// **'تنتهي {date}'**
  String docExpiry(Object date);

  /// No description provided for @docExpired.
  ///
  /// In ar, this message translates to:
  /// **'منتهي'**
  String get docExpired;

  /// No description provided for @docDaysLeft.
  ///
  /// In ar, this message translates to:
  /// **'متبقٍ {n} يوم'**
  String docDaysLeft(Object n);

  /// No description provided for @distanceAway.
  ///
  /// In ar, this message translates to:
  /// **'تبعد {d}'**
  String distanceAway(Object d);

  /// No description provided for @notificationsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get notificationsTitle;

  /// No description provided for @markAllRead.
  ///
  /// In ar, this message translates to:
  /// **'قراءة الكل'**
  String get markAllRead;

  /// No description provided for @fromCamera.
  ///
  /// In ar, this message translates to:
  /// **'التقاط بالكاميرا'**
  String get fromCamera;

  /// No description provided for @fromGallery.
  ///
  /// In ar, this message translates to:
  /// **'اختيار من المعرض'**
  String get fromGallery;

  /// No description provided for @attachedFile.
  ///
  /// In ar, this message translates to:
  /// **'تم إرفاق: {name}'**
  String attachedFile(Object name);

  /// No description provided for @attachRequired.
  ///
  /// In ar, this message translates to:
  /// **'أرفق المستند المطلوب'**
  String get attachRequired;

  /// No description provided for @chooseTime.
  ///
  /// In ar, this message translates to:
  /// **'اختر الوقت'**
  String get chooseTime;

  /// No description provided for @checkOutTime.
  ///
  /// In ar, this message translates to:
  /// **'وقت الانصراف'**
  String get checkOutTime;

  /// No description provided for @checkInTime.
  ///
  /// In ar, this message translates to:
  /// **'وقت الحضور'**
  String get checkInTime;

  /// No description provided for @retakePhoto.
  ///
  /// In ar, this message translates to:
  /// **'إعادة التصوير'**
  String get retakePhoto;

  /// No description provided for @takeProofPhoto.
  ///
  /// In ar, this message translates to:
  /// **'التقط صورة الإثبات'**
  String get takeProofPhoto;

  /// No description provided for @serviceSoon.
  ///
  /// In ar, this message translates to:
  /// **'هذه الخدمة بانتظار تفعيلها من الخادم'**
  String get serviceSoon;

  /// No description provided for @noRecordDay.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد سجل لهذا اليوم'**
  String get noRecordDay;

  /// No description provided for @noEmployees.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد موظفون'**
  String get noEmployees;

  /// No description provided for @attachmentsLabel.
  ///
  /// In ar, this message translates to:
  /// **'المرفقات'**
  String get attachmentsLabel;

  /// No description provided for @decidedByLabel.
  ///
  /// In ar, this message translates to:
  /// **'صاحب القرار'**
  String get decidedByLabel;

  /// No description provided for @requesterLabel.
  ///
  /// In ar, this message translates to:
  /// **'مقدم الطلب'**
  String get requesterLabel;

  /// No description provided for @equipSkipped.
  ///
  /// In ar, this message translates to:
  /// **'لم تُنقل: {names}'**
  String equipSkipped(String names);

  /// No description provided for @clearSelection.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء التحديد'**
  String get clearSelection;

  /// No description provided for @searchSite.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم الموقع'**
  String get searchSite;

  /// No description provided for @searchAny.
  ///
  /// In ar, this message translates to:
  /// **'ابحث…'**
  String get searchAny;

  /// No description provided for @searchEquip.
  ///
  /// In ar, this message translates to:
  /// **'ابحث باسم المعدة أو الكود'**
  String get searchEquip;

  /// No description provided for @searchMessages.
  ///
  /// In ar, this message translates to:
  /// **'ابحث في الرسائل'**
  String get searchMessages;

  /// No description provided for @searchRequests.
  ///
  /// In ar, this message translates to:
  /// **'ابحث برقم الطلب أو العنوان'**
  String get searchRequests;

  /// No description provided for @teamDroppedOffSite.
  ///
  /// In ar, this message translates to:
  /// **'تمت إزالة {count} من خارج مواقعك من فريقك'**
  String teamDroppedOffSite(int count);

  /// No description provided for @addRentalWorker.
  ///
  /// In ar, this message translates to:
  /// **'تعيين عامل إيجاري'**
  String get addRentalWorker;

  /// No description provided for @rwName.
  ///
  /// In ar, this message translates to:
  /// **'اسم العامل'**
  String get rwName;

  /// No description provided for @rwIqama.
  ///
  /// In ar, this message translates to:
  /// **'رقم الإقامة'**
  String get rwIqama;

  /// No description provided for @rwNationality.
  ///
  /// In ar, this message translates to:
  /// **'الجنسية'**
  String get rwNationality;

  /// No description provided for @rwJob.
  ///
  /// In ar, this message translates to:
  /// **'المهنة'**
  String get rwJob;

  /// No description provided for @rwDailyRate.
  ///
  /// In ar, this message translates to:
  /// **'اليومية (ر.س)'**
  String get rwDailyRate;

  /// No description provided for @rwStart.
  ///
  /// In ar, this message translates to:
  /// **'تاريخ البدء'**
  String get rwStart;

  /// No description provided for @rwSent.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال تعيين {name} للاعتماد'**
  String rwSent(String name);

  /// No description provided for @rwInvalid.
  ///
  /// In ar, this message translates to:
  /// **'أكمل الاسم والمهنة والموقع واليومية'**
  String get rwInvalid;

  /// No description provided for @fileOpenFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر فتح الملف'**
  String get fileOpenFailed;

  /// No description provided for @openInBrowser.
  ///
  /// In ar, this message translates to:
  /// **'فتح في المتصفح'**
  String get openInBrowser;

  /// No description provided for @tileAddRental.
  ///
  /// In ar, this message translates to:
  /// **'تعيين عامل إيجاري'**
  String get tileAddRental;

  /// No description provided for @tileAddRentalSub.
  ///
  /// In ar, this message translates to:
  /// **'عامل جديد على الموقع'**
  String get tileAddRentalSub;

  /// No description provided for @deviceAutoRequested.
  ///
  /// In ar, this message translates to:
  /// **'أُرسل طلب تفعيل هذا الجهاز تلقائيًا، بانتظار موافقة الإدارة'**
  String get deviceAutoRequested;

  /// No description provided for @changePhoto.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الصورة'**
  String get changePhoto;

  /// No description provided for @photoUpdated.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديث الصورة'**
  String get photoUpdated;

  /// No description provided for @safetyWarnings.
  ///
  /// In ar, this message translates to:
  /// **'تنبيهات من المستودع:'**
  String get safetyWarnings;

  /// No description provided for @addAnotherPhoto.
  ///
  /// In ar, this message translates to:
  /// **'إضافة صورة أخرى (اختياري)'**
  String get addAnotherPhoto;

  /// No description provided for @rentalPending.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار اعتماد التعيين'**
  String get rentalPending;

  /// No description provided for @rentalPendingToast.
  ///
  /// In ar, this message translates to:
  /// **'لا يمكن تحضيره قبل اعتماد طلب تعيينه'**
  String get rentalPendingToast;

  /// No description provided for @deviceNotActive.
  ///
  /// In ar, this message translates to:
  /// **'الجهاز غير مفعّل'**
  String get deviceNotActive;

  /// No description provided for @deviceWaitApproval.
  ///
  /// In ar, this message translates to:
  /// **'بعد موافقة الإدارة سجّل الدخول مرة أخرى من نفس الجهاز.'**
  String get deviceWaitApproval;

  /// No description provided for @deviceAlreadyAsked.
  ///
  /// In ar, this message translates to:
  /// **'الطلب مُرسل من قبل وما زال بانتظار موافقة الإدارة.'**
  String get deviceAlreadyAsked;

  /// No description provided for @gotIt.
  ///
  /// In ar, this message translates to:
  /// **'حسنًا'**
  String get gotIt;

  /// No description provided for @chk_minimumStay.
  ///
  /// In ar, this message translates to:
  /// **'مضى وقت كافٍ على حضورك'**
  String get chk_minimumStay;

  /// No description provided for @punchOutAt.
  ///
  /// In ar, this message translates to:
  /// **'الانصراف متاح الساعة {time}'**
  String punchOutAt(String time);

  /// No description provided for @punchOutConfirm.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد تسجيل الانصراف الآن؟'**
  String get punchOutConfirm;

  /// No description provided for @punchOutConfirmHint.
  ///
  /// In ar, this message translates to:
  /// **'الانصراف ينهي يوم عملك. إذا كنت ما زلت تعمل فاضغط رجوع.'**
  String get punchOutConfirmHint;

  /// No description provided for @punchOutYes.
  ///
  /// In ar, this message translates to:
  /// **'نعم، تسجيل الانصراف'**
  String get punchOutYes;

  /// No description provided for @punchOutNo.
  ///
  /// In ar, this message translates to:
  /// **'رجوع، ما زلت أعمل'**
  String get punchOutNo;

  /// No description provided for @selfieHint.
  ///
  /// In ar, this message translates to:
  /// **'ضع وجهك داخل الصورة ثم اضغط زر التصوير'**
  String get selfieHint;

  /// No description provided for @usePhoto.
  ///
  /// In ar, this message translates to:
  /// **'استخدام الصورة'**
  String get usePhoto;

  /// No description provided for @cameraClose.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get cameraClose;

  /// No description provided for @cameraFlip.
  ///
  /// In ar, this message translates to:
  /// **'تبديل الكاميرا'**
  String get cameraFlip;

  /// No description provided for @cameraDenied.
  ///
  /// In ar, this message translates to:
  /// **'اسمح للتطبيق باستخدام الكاميرا لالتقاط الصورة'**
  String get cameraDenied;

  /// No description provided for @cameraFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تشغيل الكاميرا'**
  String get cameraFailed;

  /// No description provided for @useSystemCamera.
  ///
  /// In ar, this message translates to:
  /// **'استخدام كاميرا الهاتف'**
  String get useSystemCamera;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
