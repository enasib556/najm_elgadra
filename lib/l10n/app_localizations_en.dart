// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Najm Elgadra';

  @override
  String get back => 'Back';

  @override
  String get inboxTitle => 'Messages & circulars';

  @override
  String get circularPrefix => 'Circular:';

  @override
  String get splashBrand => 'NAJM';

  @override
  String get splashCompany => 'Najm Al-Ghadra Contracting';

  @override
  String get loginWelcome => 'Welcome to\nHodoori';

  @override
  String get loginSubtitle => 'Clock in and out from your work site';

  @override
  String get loginUserLabel => 'Username or employee code';

  @override
  String get passwordLabel => 'Password';

  @override
  String get loginOwnerNote => 'Accounts are created by the system owner';

  @override
  String get forgotPasswordLink => 'Forgot password?';

  @override
  String get loginButton => 'Sign in';

  @override
  String get loginPlatforms => 'Android • iOS • Web — same account';

  @override
  String get forgotTitle => 'Forgot your password?';

  @override
  String get forgotSubtitle =>
      'Enter your details and the reset request goes to the system owner';

  @override
  String get employeeCode => 'Employee code';

  @override
  String get nationalId => 'ID number';

  @override
  String get nationalIdHint => 'Enter your ID number';

  @override
  String get forgotNote =>
      'Only the system owner creates and changes passwords, to keep accounts safe.';

  @override
  String get sendRequest => 'Send request';

  @override
  String get backToLogin => 'Back to sign in';

  @override
  String get requestSentTitle => 'Your request was sent';

  @override
  String get forgotSentSubtitle =>
      'The system owner will contact you with a new password';

  @override
  String get requestNumber => 'Request no.';

  @override
  String get sentTo => 'Sent to';

  @override
  String get systemOwner => 'System owner';

  @override
  String get navHome => 'Home';

  @override
  String get navRecord => 'My record';

  @override
  String get navPunch => 'Punch';

  @override
  String get navRequests => 'Requests';

  @override
  String get navProfile => 'Account';

  @override
  String get navTeam => 'My team';

  @override
  String get navRental => 'Rentals';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get thisWeek => 'This week';

  @override
  String get myScheduleLink => 'My schedule ←';

  @override
  String get services => 'Services';

  @override
  String get punchIn => 'Clock in';

  @override
  String get punchOut => 'Clock out';

  @override
  String get insidePunchWindow => 'Within punch window';

  @override
  String punchedInAt(Object time) {
    return 'In at $time';
  }

  @override
  String get nowLabel => 'Now ';

  @override
  String get graceLeftLabel => ' — grace period ends in ';

  @override
  String get workDurationLabel => 'Worked ';

  @override
  String get expectedOutLabel => ' — expected out ';

  @override
  String get tileRecord => 'My record';

  @override
  String get tileRecordSub => 'Daily attendance';

  @override
  String get tileSchedule => 'My schedule';

  @override
  String get tileScheduleSub => 'Weekly shift';

  @override
  String get tileRequests => 'My requests';

  @override
  String get tileRequestsSub => 'Leave, punch fix';

  @override
  String get tileProfile => 'My details';

  @override
  String get tileProfileSub => 'Read only';

  @override
  String get tileInbox => 'Messages';

  @override
  String get tileInboxSub => 'Warnings, letters, tasks';

  @override
  String mySitesCount(Object count) {
    return 'My sites: $count';
  }

  @override
  String get recenter => 'Locate again';

  @override
  String get locating => 'Locating you…';

  @override
  String get locatingHint => 'Location is read only now, no tracking';

  @override
  String insideSite(Object site) {
    return 'Inside $site';
  }

  @override
  String get autoPickedSite => 'Site picked automatically from your sites';

  @override
  String get outsideSites => 'You are outside your sites';

  @override
  String nearestSite(Object range, Object site) {
    return 'Nearest site: $site — range $range';
  }

  @override
  String get freePunchLocating => 'Free punch — locating you…';

  @override
  String get freePunchOk => 'Free punch — allowed from anywhere';

  @override
  String get freeDistance => 'Free';

  @override
  String get checkActive => 'Active employee';

  @override
  String get checkNotOnLeave => 'Not on leave';

  @override
  String get checkShiftToday => 'Shift today 8 PM';

  @override
  String get checkInWindow => 'Within punch window';

  @override
  String get checkInRange => 'Inside site range';

  @override
  String get checkNotDuplicate => 'Not duplicated';

  @override
  String get askEngineer => 'Can\'t punch? Ask the engineer';

  @override
  String get askEngineerSent =>
      'Site engineer Eng. Khaled Mansour was alerted to log you manually';

  @override
  String get punchedInTitle => 'Clocked in';

  @override
  String get punchedOutTitle => 'Clocked out';

  @override
  String get siteLabel => 'Site';

  @override
  String get statusLabel => 'Status';

  @override
  String get onTimeGrace => 'On time (within grace)';

  @override
  String get freeOnTime => 'Free punch — on time';

  @override
  String get shiftComplete => 'Shift complete — 11:55 h';

  @override
  String get timeFrom => 'Time source';

  @override
  String get serverTime => 'Server — cannot be edited';

  @override
  String get done => 'Done';

  @override
  String get punchVisibleToast =>
      'Your attendance is now visible to management';

  @override
  String metersShort(Object value) {
    return '$value m';
  }

  @override
  String get scheduleTitle => 'My weekly schedule';

  @override
  String get weeklyRecurring => 'Repeats weekly';

  @override
  String get restDay => 'Off';

  @override
  String get punchRules => 'Punch rules';

  @override
  String get lateGrace => 'Late grace';

  @override
  String get noDeduction => 'No deduction';

  @override
  String get punchWindow => 'Punch window';

  @override
  String get appClosesAfter => 'App closes after';

  @override
  String get bandOnTime => 'On time';

  @override
  String get bandLate => 'Late — deduction per owner';

  @override
  String get bandManual => 'Manual entry';

  @override
  String bandAfter(Object time) {
    return 'After $time';
  }

  @override
  String get recordTitle => 'My record';

  @override
  String get statPresent => 'Present';

  @override
  String get statLate => 'Late';

  @override
  String get statAbsent => 'Absent';

  @override
  String get statManual => 'Manual';

  @override
  String get filterAll => 'All';

  @override
  String get kindApp => 'App';

  @override
  String get kindManual => 'Manual';

  @override
  String get kindCorrection => 'Correction';

  @override
  String get kindAbsent => 'Absent';

  @override
  String get inLabel => 'In';

  @override
  String get outLabel => 'Out';

  @override
  String get requestsTitle => 'My requests';

  @override
  String get requestsRaisedTitle => 'Submitted requests';

  @override
  String get filterPending => 'Pending';

  @override
  String get filterApproved => 'Approved';

  @override
  String get filterRejected => 'Rejected';

  @override
  String get newRequest => 'New request';

  @override
  String get fabManual => 'Manual entry';

  @override
  String get fabSafety => 'Safety request';

  @override
  String get chooseRequestType => 'Choose request type';

  @override
  String get reqCorrection => 'Punch correction';

  @override
  String get reqCorrectionSub => 'Missed in/out or wrong time';

  @override
  String get reqLeave => 'Leave request';

  @override
  String get reqLeaveSub => 'Annual, sick, emergency, unpaid';

  @override
  String get reqOther => 'Other request';

  @override
  String get reqOtherSub => 'A note or request to management';

  @override
  String get stepRequester => 'Requester';

  @override
  String get stepEngineer => 'Site engineer';

  @override
  String get stepHr => 'HR';

  @override
  String get stepDone => 'Done';

  @override
  String get stepYou => 'You';

  @override
  String get stepOwner => 'System owner';

  @override
  String get stepRegister => 'Recorded';

  @override
  String get stepProjectManager => 'Project manager';

  @override
  String get stepManager => 'Direct manager';

  @override
  String get reqSentSub => 'You can track it in My requests';

  @override
  String get waitingFor => 'Waiting for';

  @override
  String get requestType => 'Request type';

  @override
  String get followInRequests => 'Track in My requests';

  @override
  String nowSuffix(Object no) {
    return '$no • now';
  }

  @override
  String get approvalPath => 'Approval path';

  @override
  String currentRecord(Object day) {
    return 'Current record — $day';
  }

  @override
  String get missingOut => 'Missing out';

  @override
  String get dayLabel => 'Day';

  @override
  String get correctionType => 'Correction type';

  @override
  String get corrForgotOut => 'Forgot punch-out';

  @override
  String get corrForgotIn => 'Forgot punch-in';

  @override
  String get corrWrongTime => 'Wrong time';

  @override
  String get corrWrongSite => 'Wrong site';

  @override
  String get corrOutTime => 'Correct out time';

  @override
  String get corrInTime => 'Correct in time';

  @override
  String get corrTime => 'Correct time';

  @override
  String get corrSite => 'Correct site';

  @override
  String get reasonLabel => 'Reason';

  @override
  String get attachOptional => 'Attach a file (optional)';

  @override
  String get sendCorrection => 'Send correction request';

  @override
  String get leaveType => 'Leave type';

  @override
  String get leaveAnnual => 'Annual';

  @override
  String get leaveSick => 'Sick';

  @override
  String get leaveEmergency => 'Emergency';

  @override
  String get leaveUnpaid => 'Unpaid';

  @override
  String get fromLabel => 'From';

  @override
  String get toLabel => 'To';

  @override
  String durationDays(Object days) {
    return 'Duration: $days days';
  }

  @override
  String expectedReturn(Object date) {
    return 'Expected return: $date';
  }

  @override
  String get substitute => 'Substitute employee (optional)';

  @override
  String get chooseEmployee => 'Choose an employee';

  @override
  String get notesOptional => 'Notes (optional)';

  @override
  String get attachSickDoc => 'Attach a document — required for sick leave';

  @override
  String get leaveNote =>
      'Once approved, app attendance is paused during the leave and the leave form is printed with approver signatures.';

  @override
  String get sendLeave => 'Send leave request';

  @override
  String leaveItemTitle(Object days, Object type) {
    return '$type leave — $days days';
  }

  @override
  String get categoryLabel => 'Category';

  @override
  String get catAdmin => 'Administrative';

  @override
  String get catHousing => 'Housing';

  @override
  String get catTransport => 'Transport';

  @override
  String get catLetter => 'Letter / certificate';

  @override
  String get catComplaint => 'Complaint or suggestion';

  @override
  String get catOther => 'Other';

  @override
  String get subjectLabel => 'Subject';

  @override
  String get detailsLabel => 'Details';

  @override
  String get otherNote =>
      'The request goes to HR and shows in My requests with its status.';

  @override
  String get activeStatus => '● Active';

  @override
  String get readOnlyNote => 'Read only — changes are made by management';

  @override
  String get nameLabel => 'Name';

  @override
  String get jobLabel => 'Job';

  @override
  String get mySites => 'My assigned sites';

  @override
  String mySitesSub(Object count) {
    return '$count sites you can punch from';
  }

  @override
  String get logout => 'Log out';

  @override
  String get sitesNote =>
      'You can punch in/out only from these sites. They are set by the system owner.';

  @override
  String rangeLabel(Object range) {
    return 'Range $range';
  }

  @override
  String get insideNow => 'Inside range now';

  @override
  String get newMessageToAdmin => '✉ New message to management';

  @override
  String get tabLetters => 'My letters';

  @override
  String get tabMine => 'My messages';

  @override
  String get tabCircs => 'Circulars';

  @override
  String get composeTitle => 'Message to management';

  @override
  String get topicLabel => 'Subject';

  @override
  String get topicHint => 'e.g. Salary advance';

  @override
  String get messageHint => 'Write your message…';

  @override
  String get sendToAdmin => 'Send to management';

  @override
  String get msgMine => 'My message';

  @override
  String get msgCirc => 'Circular';

  @override
  String get msgWarn => 'Warning';

  @override
  String get msgTask => 'Assignment / external task';

  @override
  String get msgLetter => 'Letter';

  @override
  String dueDate(Object date) {
    return 'Due $date';
  }

  @override
  String get meLabel => 'Me';

  @override
  String get adminLabel => 'Management';

  @override
  String get replyHint => 'Write your reply…';

  @override
  String get send => 'Send';

  @override
  String get sendReply => 'Send reply';

  @override
  String get acknowledge => 'Acknowledge';

  @override
  String yourReply(Object text) {
    return '💬 Your reply: $text';
  }

  @override
  String get writeReplyFirst => 'Write a reply first';

  @override
  String get sentOk => 'Sent ✓';

  @override
  String get replySentToAdmin => 'Your reply was sent ✓';

  @override
  String get ackToast => 'Marked as read';

  @override
  String get writeSubjectBody => 'Write a subject and message';

  @override
  String get messageSentToAdmin => 'Your message was sent ✓';

  @override
  String get adminReplied => 'Management replied to your message';

  @override
  String get nowWord => 'now';

  @override
  String get teamTitle => 'My team';

  @override
  String teamWithMe(Object count) {
    return '$count with me';
  }

  @override
  String get teamNote =>
      'Pick the employees with you. They show first and are preselected in manual entry and extras.';

  @override
  String get searchHint => 'Search by name or code';

  @override
  String get segWithMe => 'With me';

  @override
  String get segAllEmployees => 'All employees';

  @override
  String get withMeToggle => '✓ With me';

  @override
  String get addToggle => '+ Add';

  @override
  String get saveTeam => 'Save team';

  @override
  String teamSaved(Object count) {
    return 'Team saved';
  }

  @override
  String get engPunchCaption => 'My punch — today’s shift';

  @override
  String get teamToday => 'My team today';

  @override
  String teamTodaySub(Object count, Object site) {
    return '$count employees with me • $site';
  }

  @override
  String get editTeam => 'Edit team';

  @override
  String get quickActions => 'Quick actions';

  @override
  String get tileManual => 'Manual attendance';

  @override
  String get tileManualSub => 'With photo proof';

  @override
  String get tileExtras => 'Submit extras';

  @override
  String get tileExtrasSub => 'Friday or occasion';

  @override
  String get tileRental => 'Rental attendance';

  @override
  String get tileRentalSub => 'Date range';

  @override
  String get tileStop => 'Stop rental worker';

  @override
  String get tileStopSub => 'Stop request for approval';

  @override
  String get tileTeamSub => 'Pick who works with you';

  @override
  String get tileMyRequestsSub => 'Track approvals';

  @override
  String get tileSafety => 'Safety request';

  @override
  String get tileSafetySub => 'Safety gear for employees';

  @override
  String get tileEquip => 'Equipment';

  @override
  String get tileEquipSub => 'Assign equipment to site';

  @override
  String get tileMessages => 'Messages';

  @override
  String get tileMessagesSub => 'Letters, tasks, circulars';

  @override
  String get chooseEmployees => 'Choose employees';

  @override
  String get chooseEmployeesSub =>
      'Your team is preselected — you can pick anyone in the company';

  @override
  String segMyTeam(Object count) {
    return 'My team ($count)';
  }

  @override
  String get noEmployeeSelected => 'No employee selected';

  @override
  String get movementDetails => 'Movement details';

  @override
  String get movementType => 'Movement type';

  @override
  String get mvIn => 'In';

  @override
  String get mvOut => 'Out';

  @override
  String get mvBoth => 'Both';

  @override
  String get dateTime => 'Date & time';

  @override
  String get rsPhone => 'Phone fault';

  @override
  String get rsNoNet => 'No internet';

  @override
  String get rsGps => 'Location error';

  @override
  String get rsNoSmart => 'No smartphone';

  @override
  String get rsWindow => 'Punch window closed';

  @override
  String get manualNotesHint => 'e.g. phone broken, came with the team';

  @override
  String get photoProof => 'Photo proof';

  @override
  String get photoNote =>
      'Photo proof is enabled by the system owner. Take a photo showing the employee at work.';

  @override
  String get photoTaken => 'Photo taken — with time and your phone location';

  @override
  String get takePhoto => 'Take photo';

  @override
  String get reviewSend => 'Review & send';

  @override
  String get employeesLabel => 'Employees';

  @override
  String get movementLabel => 'Movement';

  @override
  String get timeLabel => 'Time';

  @override
  String get photoVisible => 'Visible to approvers only';

  @override
  String get approvalPathOwner => 'Approval path (set by owner)';

  @override
  String get stepUpload => 'You\nsubmit';

  @override
  String get stepOwnerTwo => 'System\nowner';

  @override
  String get stepRecordAttendance => 'Attendance\nrecorded';

  @override
  String get next => 'Next';

  @override
  String get sendForApproval => 'Send for approval';

  @override
  String get sentForApproval => 'Sent for approval';

  @override
  String get notCountedUntil =>
      'Attendance is not counted until final approval';

  @override
  String manualItemTitle(Object count) {
    return 'Manual attendance — $count employees';
  }

  @override
  String get segFriday => 'Friday';

  @override
  String get segOccasion => 'Occasion';

  @override
  String get segHours => 'Hours';

  @override
  String get chooseSite => 'Choose site';

  @override
  String employeesSelected(Object count) {
    return 'Employees — $count selected';
  }

  @override
  String totalHours(Object hours) {
    return ' • $hours h total';
  }

  @override
  String get selectMyTeam => 'Select my team';

  @override
  String hoursValue(Object hours) {
    return '$hours h';
  }

  @override
  String get extrasNote =>
      'Goes through extras approval: project manager → owner. The same employee can’t be repeated on the same day.';

  @override
  String submitExtras(Object count) {
    return 'Submit extras — $count employees';
  }

  @override
  String get chooseSiteFirst => 'Choose a site first';

  @override
  String get extrasSent => 'Extras submitted';

  @override
  String extrasSentSub(Object kind, Object site) {
    return '$kind — $site — awaiting approval';
  }

  @override
  String extrasItemTitle(Object count, Object kind) {
    return 'Extras $kind — $count employees';
  }

  @override
  String periodDays(Object days) {
    return 'Period: $days days';
  }

  @override
  String get changePeriod => 'Change period';

  @override
  String presentOf(Object days, Object n, Object total) {
    return '$n of $total present — $days days';
  }

  @override
  String get selectAll => 'Select all';

  @override
  String get submitRental => 'Submit for approval';

  @override
  String dupWarning(Object date) {
    return '⚠ Already recorded at another site on $date';
  }

  @override
  String workerDays(Object days, Object job) {
    return '$job • $days days';
  }

  @override
  String dupToast(Object date, Object site) {
    return '⚠ A worker can’t be recorded twice on the same date — already at $site on $date';
  }

  @override
  String rentalSentToast(Object range) {
    return 'Attendance $range sent to the project manager';
  }

  @override
  String get calHintStart => 'Tap the start day, then the end day';

  @override
  String get calHintEnd => 'Choose the end day';

  @override
  String calHintRange(Object days, Object from, Object to) {
    return 'From $from to $to — $days days';
  }

  @override
  String get confirmPeriod => 'Confirm period';

  @override
  String get calWeekdays => 'S,S,M,T,W,T,F';

  @override
  String get workerLabel => 'Worker';

  @override
  String get stopDate => 'Stop date';

  @override
  String get stopReason => 'Stop reason';

  @override
  String get stNoNeed => 'No longer needed';

  @override
  String get stWorkerRequest => 'Worker’s request';

  @override
  String get stDiscipline => 'Lack of discipline';

  @override
  String get stopNote =>
      'Once approved, the worker shows as stopped in the payroll and the owner can settle the account.';

  @override
  String get stepOwnerShort => 'Owner';

  @override
  String get sendStop => 'Send stop request';

  @override
  String stopSentToast(Object name) {
    return 'Stop request for $name sent to the project manager';
  }

  @override
  String get forWhom => 'Who is it for?';

  @override
  String get forWhomSub => 'Choose employees — you can pick more than one';

  @override
  String get segRentalLabor => 'Rental labor';

  @override
  String get itemsNeeded => 'Requested items';

  @override
  String get itemsNeededSub => 'Pick up to 3 items per person';

  @override
  String pickCount(Object n) {
    return '$n / 3';
  }

  @override
  String chooseSize(Object group) {
    return '$group — choose size';
  }

  @override
  String chooseKind(Object group) {
    return '$group — choose type';
  }

  @override
  String get recentWarnHint =>
      '⚠ Received the same item in the last 3 months — owner decides';

  @override
  String get maxItems => 'Max 3 items per person';

  @override
  String get reviewRequest => 'Review request';

  @override
  String receivedWarn(Object date, Object days, Object item) {
    return 'Received $item $days days ago ($date) — under 3 months. Owner decides.';
  }

  @override
  String get stockTotal => 'Total issued from stock';

  @override
  String stockChip(Object item, Object qty, Object stock) {
    return '$item × $qty (available $stock)';
  }

  @override
  String get safetyNote =>
      'The owner approves or rejects per employee. Once approved, the issue is logged and stock is deducted automatically.';

  @override
  String get stepIssue => 'Issue & deduct';

  @override
  String nextWithCount(Object count) {
    return 'Next — $count employees';
  }

  @override
  String get pickItemEach => 'Pick an item for each person';

  @override
  String get sendToOwner => 'Send to owner';

  @override
  String get safetySent => 'Safety request sent';

  @override
  String get safetySentSub => 'Stock is not deducted before owner approval';

  @override
  String safetyItemTitle(Object count) {
    return 'Safety request — $count employees';
  }

  @override
  String get equipTitle => 'Site equipment';

  @override
  String get pickSiteStep => '1. Choose the site';

  @override
  String get onSiteNow => 'On this site now';

  @override
  String get loadNewStep => '2. Load new equipment on the site';

  @override
  String get fromDate => 'From date';

  @override
  String loadButton(Object count, Object site) {
    return 'Load $count on $site';
  }

  @override
  String get chooseEquipFirst => 'Choose equipment first';

  @override
  String get equipNote =>
      'Loaded equipment shows to management in the dashboard and its cost is charged to the site.';

  @override
  String get working => 'Working';

  @override
  String get broken => 'Down';

  @override
  String get reportFault => 'Report fault';

  @override
  String get markFixed => 'Mark fixed';

  @override
  String get releaseEquip => 'Release from site';

  @override
  String equipSince(Object code, Object date) {
    return '$code • since $date';
  }

  @override
  String equipAvailable(Object code) {
    return '$code • available';
  }

  @override
  String get noEquipOnSite => 'No equipment on this site';

  @override
  String get allEquipLoaded => 'All equipment is assigned';

  @override
  String get faultToast => 'Fault reported to management';

  @override
  String get fixedToast => 'Marked as fixed';

  @override
  String get releasedToast => 'Equipment released';

  @override
  String loadedToast(Object count, Object site) {
    return '$count loaded on $site ✓';
  }

  @override
  String get permissionsBy => 'Your permissions are set by the system owner';

  @override
  String get availableActions => 'Actions available to you';

  @override
  String permAllowed(Object name) {
    return '✓ $name';
  }

  @override
  String permDenied(Object name) {
    return '✕ $name';
  }

  @override
  String get tileSafetyWorkersSub => 'Safety gear for workers';

  @override
  String get locationErrorTitle => 'Couldn’t get your location';

  @override
  String get locationDenied => 'Allow location access to punch in';

  @override
  String get locationDeniedForever =>
      'Location permission is blocked — enable it in Settings';

  @override
  String get locationServiceOff =>
      'Location (GPS) is off — turn it on and retry';

  @override
  String get locationTimeout =>
      'Couldn’t fix your location — try in the open and retry';

  @override
  String get locationMocked =>
      'Mock location detected — turn off location-spoofing apps';

  @override
  String get retry => 'Retry';

  @override
  String get openSettings => 'Open settings';

  @override
  String accuracyLabel(Object m) {
    return '±$m m accuracy';
  }

  @override
  String kmShort(Object value) {
    return '$value km';
  }

  @override
  String get demoAccounts => 'Demo accounts (preview)';

  @override
  String get roleEmployee => 'Employee';

  @override
  String get roleEngineer => 'Site engineer';

  @override
  String get roleSupervisor => 'Supervisor';

  @override
  String get loginRequired => 'Enter your username and password';

  @override
  String get dashboardAccount =>
      'This account belongs to the dashboard, not the mobile app';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get userHint => 'Account number or email';

  @override
  String get changePasswordTitle => 'Change password';

  @override
  String get changePasswordSub =>
      'You must change your password before continuing';

  @override
  String get currentPassword => 'Current password';

  @override
  String get newPassword => 'New password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get passwordsMismatch => 'Passwords do not match';

  @override
  String get passwordTooShort => 'Password must be at least 6 characters';

  @override
  String get save => 'Save';

  @override
  String get resetCode => 'Reset code';

  @override
  String get resetCodeHint => 'The code sent to you';

  @override
  String get sendCode => 'Send code';

  @override
  String get resetPassword => 'Set password';

  @override
  String get passwordChanged => 'Password changed';

  @override
  String get identifierLabel => 'Account number or email';

  @override
  String get codeSent => 'Reset code sent';

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get loadError => 'Couldn\'t load data';

  @override
  String get emptyList => 'Nothing here yet';

  @override
  String get noShiftToday => 'No shift today';

  @override
  String shiftOfDay(Object date) {
    return 'Today\'s shift — $date';
  }

  @override
  String shiftEndsNextDay(Object day) {
    return 'Ends $day morning';
  }

  @override
  String graceChip(Object value) {
    return 'Grace $value';
  }

  @override
  String windowChip(Object value) {
    return 'Punch window $value';
  }

  @override
  String get lateByLabel => ' — late ';

  @override
  String shiftDoneToday(Object value) {
    return 'Shift done today — $value';
  }

  @override
  String get workedLabel => 'Worked: ';

  @override
  String get stWaiting => 'Not in yet';

  @override
  String get stPresent => 'Present';

  @override
  String get stLate => 'Late';

  @override
  String get stAbsent => 'Absent';

  @override
  String get stLeave => 'On leave';

  @override
  String get stOff => 'Off';

  @override
  String get stCheckedIn => 'At work';

  @override
  String get stManual => 'Manual';

  @override
  String get teamNoteApi =>
      'Your team by assigned sites, with each person\'s attendance today.';

  @override
  String teamCount(Object count) {
    return '$count people';
  }

  @override
  String sitesLine(Object names) {
    return 'My sites: $names';
  }

  @override
  String get viewAll => 'View all';

  @override
  String get chk_active => 'Active employee';

  @override
  String get chk_shift => 'Shift assigned';

  @override
  String get chk_leave => 'Not on leave';

  @override
  String get chk_workingDay => 'Working day';

  @override
  String get chk_window => 'Inside punch window';

  @override
  String get chk_range => 'Inside site range';

  @override
  String get chk_sequence => 'Not duplicated';

  @override
  String get chk_device => 'Device approved';

  @override
  String get checkingGate => 'Checking punch rules…';

  @override
  String get blockedTitle => 'You can\'t punch right now';

  @override
  String get selfieNeeded => 'Take a selfie to verify the punch';

  @override
  String lateStatus(Object value) {
    return 'Late $value';
  }

  @override
  String get onTimeStatus => 'On time';

  @override
  String workedTotal(Object value) {
    return 'Worked $value';
  }

  @override
  String siteRangeLine(Object site, Object range) {
    return '$site — range $range';
  }

  @override
  String get unavailableTitle => 'Not available yet';

  @override
  String get unavailableSub => 'This service will be enabled soon.';

  @override
  String get filterCancelled => 'Cancelled';

  @override
  String get cancelRequest => 'Cancel request';

  @override
  String get cancelRequestAsk => 'Cancel this request?';

  @override
  String get requestCancelled => 'Request cancelled';

  @override
  String get requestDetails => 'Request details';

  @override
  String get siteNone => 'No site';

  @override
  String get reqManualTile => 'Manual attendance for your team';

  @override
  String get reqManualSub => 'Record in/out for employees who could not punch';

  @override
  String get rsExternal => 'External task';

  @override
  String get rsTraining => 'Training';

  @override
  String get rsPermission => 'Permission';

  @override
  String get chooseDate => 'Choose date';

  @override
  String get confirm => 'Confirm';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get languageLabel => 'Language';

  @override
  String get languageValue => 'English';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get departmentLabel => 'Department';

  @override
  String get custodyTitle => 'Custody';

  @override
  String get documentsTitle => 'Documents';

  @override
  String docExpiry(Object date) {
    return 'Expires $date';
  }

  @override
  String get docExpired => 'Expired';

  @override
  String docDaysLeft(Object n) {
    return '$n days left';
  }

  @override
  String distanceAway(Object d) {
    return '$d away';
  }

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get markAllRead => 'Mark all read';

  @override
  String get fromCamera => 'Take a photo';

  @override
  String get fromGallery => 'Choose from gallery';

  @override
  String attachedFile(Object name) {
    return 'Attached: $name';
  }

  @override
  String get attachRequired => 'Attach the required document';

  @override
  String get chooseTime => 'Choose time';

  @override
  String get checkOutTime => 'Check-out time';

  @override
  String get checkInTime => 'Check-in time';

  @override
  String get retakePhoto => 'Retake';

  @override
  String get takeProofPhoto => 'Take proof photo';

  @override
  String get serviceSoon =>
      'This service is waiting to be enabled on the server';

  @override
  String get noRecordDay => 'No record for this day';

  @override
  String get noEmployees => 'No employees';

  @override
  String get attachmentsLabel => 'Attachments';

  @override
  String get decidedByLabel => 'Decided by';

  @override
  String get requesterLabel => 'Requested by';

  @override
  String equipSkipped(String names) {
    return 'Not moved: $names';
  }

  @override
  String get clearSelection => 'Clear selection';

  @override
  String get searchSite => 'Search sites';

  @override
  String get searchAny => 'Search…';

  @override
  String get searchEquip => 'Search equipment or code';

  @override
  String get searchMessages => 'Search messages';

  @override
  String get searchRequests => 'Search by number or title';

  @override
  String teamDroppedOffSite(int count) {
    return 'Removed $count people who are not on your sites';
  }

  @override
  String get addRentalWorker => 'Add rental worker';

  @override
  String get rwName => 'Worker name';

  @override
  String get rwIqama => 'Iqama number';

  @override
  String get rwNationality => 'Nationality';

  @override
  String get rwJob => 'Job';

  @override
  String get rwDailyRate => 'Daily rate (SAR)';

  @override
  String get rwStart => 'Start date';

  @override
  String rwSent(String name) {
    return '$name sent for approval';
  }

  @override
  String get rwInvalid => 'Fill in name, job, site and daily rate';

  @override
  String get fileOpenFailed => 'Could not open the file';

  @override
  String get openInBrowser => 'Open in browser';

  @override
  String get tileAddRental => 'Add rental worker';

  @override
  String get tileAddRentalSub => 'New worker on a site';

  @override
  String get deviceAutoRequested =>
      'A request for this device was sent automatically and is waiting for approval';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get photoUpdated => 'Photo updated';

  @override
  String get safetyWarnings => 'Notes from the store:';

  @override
  String get addAnotherPhoto => 'Add another photo (optional)';

  @override
  String get rentalPending => 'Appointment awaiting approval';

  @override
  String get rentalPendingToast =>
      'Cannot be marked before his appointment is approved';

  @override
  String get deviceNotActive => 'Device not activated';

  @override
  String get deviceWaitApproval =>
      'Once the administration approves it, sign in again from this phone.';

  @override
  String get deviceAlreadyAsked =>
      'The request was already sent and is still waiting for approval.';

  @override
  String get gotIt => 'OK';

  @override
  String get chk_minimumStay => 'Enough time since clock-in';

  @override
  String punchOutAt(String time) {
    return 'You can clock out at $time';
  }

  @override
  String get punchOutConfirm => 'Clock out now?';

  @override
  String get punchOutConfirmHint =>
      'This ends your work day. If you are still working, go back.';

  @override
  String get punchOutYes => 'Yes, clock out';

  @override
  String get punchOutNo => 'No, I am still working';

  @override
  String get selfieHint => 'Put your face in the picture, then tap the button';

  @override
  String get usePhoto => 'Use photo';

  @override
  String get cameraClose => 'Close';

  @override
  String get cameraFlip => 'Switch camera';

  @override
  String get cameraDenied =>
      'Allow the app to use the camera to take the photo';

  @override
  String get cameraFailed => 'The camera could not start';

  @override
  String get useSystemCamera => 'Use the phone camera';
}
