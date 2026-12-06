// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'আমল ট্র্যাকার';

  @override
  String get launchSubtitle => 'প্রতিদিনের আমল, এক জায়গায়';

  @override
  String get settings => 'সেটিংস';

  @override
  String get notificationsSection => 'নোটিফিকেশন';

  @override
  String get privacySection => 'প্রাইভেসি';

  @override
  String get appSection => 'অ্যাপ';

  @override
  String get languageSection => 'ভাষা';

  @override
  String get language => 'ভাষা';

  @override
  String get english => 'English';

  @override
  String get bangla => 'বাংলা';

  @override
  String get theme => 'থিম';

  @override
  String get themePrimary => 'প্রাইমারি';

  @override
  String get themeGreenish => 'সবুজাভ';

  @override
  String get themeSage => 'সেজ';

  @override
  String get themeMist => 'মিস্ট';

  @override
  String get themeLavender => 'ল্যাভেন্ডার';

  @override
  String get themeMidnight => 'মিডনাইট';

  @override
  String get themePaper => 'পেপার';

  @override
  String get themeCharcoal => 'চারকোল';

  @override
  String get morningNotification => 'সকালের নোটিফিকেশন';

  @override
  String get morningNotificationTime => 'ফজরের ১৫ মিনিট পর';

  @override
  String get morningNotificationTimeLabel => 'সকালের সময়';

  @override
  String get eveningNotification => 'সন্ধ্যার নোটিফিকেশন';

  @override
  String get eveningNotificationTime => 'মাগরিবের ১৫ মিনিট পর';

  @override
  String get eveningNotificationTimeLabel => 'সন্ধ্যার সময়';

  @override
  String get notificationTimeTapToChange => 'ট্যাপ করে সময় পরিবর্তন করুন';

  @override
  String get streakWarning => 'স্ট্রিক ওয়ার্নিং';

  @override
  String get streakWarningSubtitle => 'স্ট্রিক হারানোর আগে জানিয়ে দেবে';

  @override
  String get communityActivity => 'কমিউনিটি অ্যাক্টিভিটি';

  @override
  String get communityActivitySubtitle => 'কমিউনিটি থেকে আপডেট পাবেন';

  @override
  String get studyReviewReminder => 'অধ্যয়ন পুনরালোচনা';

  @override
  String get studyReviewReminderSubtitle =>
      'এনরোল করা পাঠের স্পেসড রিভিউ অনুস্মারক';

  @override
  String get notificationTypeStudyReview => 'অধ্যয়ন পুনরালোচনা';

  @override
  String get reminderTimes => 'রিমাইন্ডার সময়';

  @override
  String get reminderTimesDescription =>
      'ডিফল্টভাবে সকাল ও সন্ধ্যার রিমাইন্ডার ফজর ও মাগরিবের সময় অনুসরণ করে। হিসাব করা সময় বদলাতে নিজের পছন্দের সময় বেছে নিন।';

  @override
  String get prayerAdhanReminder => 'নামাযের আযান রিমাইন্ডার';

  @override
  String get prayerAdhanReminderSubtitle =>
      'প্রতিটি ওয়াক্তের আলাদা রিমাইন্ডার';

  @override
  String get prayerAdhanScreenTitle => 'নামাযের আযান রিমাইন্ডার';

  @override
  String get prayerAdhanDescription =>
      'প্রতিটি ওয়াক্তের আযান রিমাইন্ডার পান। সময় বাংলাদেশের জন্য হিসাব করা হয়।';

  @override
  String get prayerAdhanTodayTimes => 'আজকের নামাযের সময়';

  @override
  String get prayerAdhanReminderTimes => 'রিমাইন্ডার সময়';

  @override
  String get prayerAdhanReminderTimesDescription =>
      'কাস্টম সময় সেট করতে ট্যাপ করুন। প্রতিদিনের আযানের সময় ব্যবহার করতে রিসেট করুন।';

  @override
  String get prayerAdhanCalculatedTime => 'আযানের সময়';

  @override
  String get prayerAdhanCustomTimeLabel => 'কাস্টম সময়';

  @override
  String get prayerAdhanResetToAdhan => 'আযানের সময় ব্যবহার করুন';

  @override
  String get prayerAdhanOffsetTitle => 'রিমাইন্ডার কখন দেখাবে?';

  @override
  String get prayerAdhanAtTime => 'আযানের সময়';

  @override
  String get prayerAdhanChipAtTime => 'আযান';

  @override
  String prayerAdhanChipMinBefore(Object minutes) {
    return '${minutes}m আগে';
  }

  @override
  String prayerAdhanMinutesBefore(Object minutes) {
    return '$minutes মিনিট আগে';
  }

  @override
  String get prayerAdhanReliabilityTitle =>
      'ব্যাকগ্রাউন্ড রিমাইন্ডারের জন্য সেটআপ প্রয়োজন';

  @override
  String get prayerAdhanReliabilityBody =>
      'অ্যাপ বন্ধ থাকলেও আযান রিমাইন্ডার পেতে সঠিক অ্যালার্ম অনুমতি দিন। নির্ভরযোগ্য ডেলিভারির জন্য ব্যাটারি অপ্টিমাইজেশন বন্ধ করুন।';

  @override
  String get prayerAdhanAllowExactAlarms => 'সঠিক অ্যালার্ম অনুমতি দিন';

  @override
  String get prayerAdhanDisableBatteryOptimization =>
      'ব্যাটারি অপ্টিমাইজেশন বন্ধ করুন';

  @override
  String get prayerFajr => 'ফজর';

  @override
  String get prayerDhuhr => 'যোহর';

  @override
  String get prayerJummah => 'জুমুআহ';

  @override
  String get prayerAsr => 'আসর';

  @override
  String get prayerMaghrib => 'মাগরিব';

  @override
  String get prayerIsha => 'ইশা';

  @override
  String get quietHours => 'নোটিফিকেশন বিরতি';

  @override
  String get showOnLeaderboard => 'আমাকে লিডারবোর্ডে দেখান';

  @override
  String get showAnonymous => 'কমিউনিটিতে অ্যানোনিমাস দেখান';

  @override
  String get showAnonymousSubtitle => 'আপনার নাম ও ছবি হাইড থাকবে';

  @override
  String get calendarType => 'ক্যালেন্ডারের ধরন';

  @override
  String get hijri => 'হিজরি';

  @override
  String get hijriCalendar => 'হিজরি ক্যালেন্ডার';

  @override
  String get todayLabel => 'আজ';

  @override
  String get islamicEventsTitle => 'ইসলামিক অনুষ্ঠান';

  @override
  String get eventIslamicNewYear => 'ইসলামিক নববর্ষ';

  @override
  String get eventAshura => 'আশুরা';

  @override
  String get eventMawlid => 'ঈদে মিলাদুন্নবী';

  @override
  String get eventIsraMiraj => 'শবে মেরাজ';

  @override
  String get eventShabeBarat => 'শবে বরাত';

  @override
  String get eventRamadanStart => 'রমজানের শুরু';

  @override
  String get eventLaylatAlQadr => 'লাইলাতুল কদর';

  @override
  String get eventEidAlFitr => 'ঈদুল ফিতর';

  @override
  String get eventArafat => 'আরাফার দিন';

  @override
  String get eventEidAlAdha => 'ঈদুল আযহা';

  @override
  String get ramadanMode => 'রমাদান মোড';

  @override
  String get ramadanModeSubtitle => 'সিডিউল ও নোটিফিকেশন অ্যাডজাস্ট হবে';

  @override
  String get homeWidgetSettingsTitle => 'হোম স্ক্রিন উইজেট';

  @override
  String get homeWidgetSettingsSubtitle => 'যোগ করুন';

  @override
  String get homeWidgetSetupTitle => 'হোম স্ক্রিনে উইজেট যোগ করুন';

  @override
  String get homeWidgetSetupBody =>
      'হোম স্ক্রিন থেকেই আজকের আমল প্রগ্রেস চোখে রাখুন।';

  @override
  String get homeWidgetAddButton => 'উইজেট যোগ করুন';

  @override
  String get homeWidgetUnsupportedMessage =>
      'এই লঞ্চারে সরাসরি যোগ করা সাপোর্টেড নয়।';

  @override
  String get homeWidgetPinRequested =>
      'উইজেট যোগ করার অনুরোধ পাঠানো হয়েছে। হোম স্ক্রিনে কনফার্ম করুন।';

  @override
  String get homeWidgetPinFailed =>
      'এখনই উইজেট যোগ করা গেল না। নিচের ম্যানুয়াল ধাপগুলো অনুসরণ করুন।';

  @override
  String get homeWidgetIosGuide =>
      'iPhone-এ: হোম স্ক্রিনে দীর্ঘক্ষণ চাপ দিন, + চাপুন, তারপর \"Amol Tracker\" উইজেট সার্চ করুন।';

  @override
  String get homeWidgetFallbackSteps =>
      'ম্যানুয়াল ধাপ: হোম স্ক্রিনে দীর্ঘক্ষণ চাপ দিন -> Widgets -> Amol Tracker -> Add.';

  @override
  String get signOut => 'লগআউট';

  @override
  String get signOutTitle => 'লগআউট';

  @override
  String get signOutConfirm => 'আপনি কি নিশ্চিত লগআউট করতে চান?';

  @override
  String get deleteAccount => 'অ্যাকাউন্ট মুছুন';

  @override
  String get deleteAccountTitle => 'অ্যাকাউন্ট মুছুন';

  @override
  String get deleteAccountConfirm =>
      'আপনি কি নিশ্চিত যে আপনি আপনার অ্যাকাউন্ট মুছে ফেলতে চান? এই কাজটি আর ফেরানো যাবে না এবং আপনার সমস্ত ডেটা স্থায়ীভাবে মুছে ফেলা হবে।';

  @override
  String get deleteAccountFailed =>
      'অ্যাকাউন্ট মুছতে ব্যর্থ হয়েছে। আপনাকে আবার সাইন ইন করতে হতে পারে।';

  @override
  String get cancel => 'বাতিল করুন';

  @override
  String get readAction => 'পড়ুন';

  @override
  String get more => 'আরও';

  @override
  String get navHome => 'হোম';

  @override
  String get navHistory => 'ইতিহাস';

  @override
  String get navCommunity => 'কমিউনিটি';

  @override
  String get navDua => 'দোয়া';

  @override
  String get navMore => 'আরও';

  @override
  String get quickNavSection => 'দ্রুত নেভিগেশন';

  @override
  String get morningEveningDua => 'সকাল ও সন্ধ্যার দোয়া';

  @override
  String get duaTitle => 'দোয়াসমূহ';

  @override
  String get duaFavoritesTab => 'পছন্দ';

  @override
  String get duaCategoriesTab => 'বিষয়';

  @override
  String get duaAllTab => 'সব দোয়া';

  @override
  String get duaSearchHint => 'দোয়া খুঁজুন...';

  @override
  String get duaReference => 'রেফারেন্স';

  @override
  String get duaTransliteration => 'উচ্চারণ';

  @override
  String get duaTranslation => 'অনুবাদ';

  @override
  String get duaNoFavorites => 'এখনও পছন্দ নেই।\nযেকোনো দোয়ায় ★ চাপুন।';

  @override
  String get duaNoResults => 'কোনো ফলাফল পাওয়া যায়নি';

  @override
  String get duaFavAdded => 'পছন্দে যোগ হয়েছে';

  @override
  String get duaFavRemoved => 'পছন্দ থেকে সরানো হয়েছে';

  @override
  String get duaFavAdd => 'পছন্দে যোগ করুন';

  @override
  String get duaFavRemove => 'পছন্দ থেকে সরান';

  @override
  String get duaCopy => 'কপি';

  @override
  String get duaShare => 'শেয়ার';

  @override
  String get duaCopied => 'ক্লিপবোর্ডে কপি হয়েছে';

  @override
  String duaPageCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String get duaReaderOptions => 'পড়ার সেটিংস';

  @override
  String get duaReaderTextSize => 'টেক্সট সাইজ';

  @override
  String get duaReaderTextSizeNormal => 'সাধারণ';

  @override
  String get duaReaderTextSizeMedium => 'মাঝারি';

  @override
  String get duaReaderTextSizeLarge => 'বড়';

  @override
  String get duaReaderShowIntroduction => 'ভূমিকা';

  @override
  String get duaReaderShowTransliteration => 'উচ্চারণ';

  @override
  String get duaReaderShowTranslation => 'অনুবাদ';

  @override
  String get duaReaderShowReference => 'রেফারেন্স';

  @override
  String get duaReaderFocusMode => 'ফোকাস মোড';

  @override
  String get duaReaderFocusModeExit => 'ফোকাস মোড বন্ধ';

  @override
  String get duaReaderPrevious => 'আগের দোয়া';

  @override
  String get duaReaderNext => 'পরের দোয়া';

  @override
  String get duaReaderMore => 'আরও অপশন';

  @override
  String get duaReaderTextSizeDecrease => 'টেক্সট ছোট করুন';

  @override
  String get duaReaderTextSizeIncrease => 'টেক্সট বড় করুন';

  @override
  String routeNotFound(String path) {
    return 'রুট পাওয়া যায়নি: $path';
  }

  @override
  String get account => 'অ্যাকাউন্ট';

  @override
  String get devMenu => 'ডেভ মেনু';

  @override
  String get profile => 'প্রোফাইল';

  @override
  String get viewProfile => 'প্রোফাইল দেখুন';

  @override
  String get exploreSection => 'এক্সপ্লোর';

  @override
  String get leaderboard => 'লিডারবোর্ড';

  @override
  String get weekly => 'সাপ্তাহিক';

  @override
  String get monthly => 'মাসিক';

  @override
  String get todayTop => 'আজকের সেরা';

  @override
  String get weekTop => 'সপ্তাহের সেরা';

  @override
  String get monthTop => 'মাসের সেরা';

  @override
  String get streakTop => 'স্ট্রিকের সেরা';

  @override
  String get noOneYet => 'এখনো কেউ নেই';

  @override
  String get meLabel => 'আমি';

  @override
  String get notifications => 'নোটিফিকেশন';

  @override
  String get profileAndBadges => 'প্রোফাইল ও ব্যাজ';

  @override
  String get preferencesSection => 'প্রেফারেন্স';

  @override
  String get emptyDevSection => 'খালি / ডেভ';

  @override
  String get emptyStatePreview => 'এম্পটি স্টেট প্রিভিউ';

  @override
  String get devMenuAllScreens => 'ডেভ মেনু (সব স্ক্রিন)';

  @override
  String get quietHoursDescription =>
      'এই সময়ে নোটিফিকেশন সাইলেন্ট থাকবে। ডিফল্ট রাত ১২টা–৩টার সময়সীমায় কোনো সাধারণ রিমাইন্ডার নেই।';

  @override
  String get from => 'শুরু';

  @override
  String get to => 'শেষ';

  @override
  String silentFromTo(Object from, Object to) {
    return '$from থেকে $to পর্যন্ত সাইলেন্ট';
  }

  @override
  String hoursSilence(Object hours) {
    return '$hours ঘণ্টা সাইলেন্ট';
  }

  @override
  String hoursMinutesSilence(Object hours, Object minutes) {
    return '$hours ঘন্টা $minutes মিনিট সাইলেন্ট';
  }

  @override
  String get save => 'সেভ করুন';

  @override
  String get saveFabLabel => 'সেভ';

  @override
  String get alerts => 'অ্যালার্ট';

  @override
  String get markAllRead => 'সবগুলো রিড';

  @override
  String get failedLoadNotifications => 'নোটিফিকেশন লোড করা যায়নি।';

  @override
  String get noNotificationsYet => 'এখনও কোনো নোটিফিকেশন নেই';

  @override
  String get justNow => 'এইমাত্র';

  @override
  String minutesAgo(Object minutes) {
    return '$minutesমি আগে';
  }

  @override
  String hoursAgo(Object hours) {
    return '$hoursঘন্টা আগে';
  }

  @override
  String daysAgo(Object days) {
    return '$daysদিন আগে';
  }

  @override
  String weeksAgo(Object weeks) {
    return '$weeksসপ্তাহ আগে';
  }

  @override
  String get welcome => 'স্বাগতম';

  @override
  String get today => 'আজ';

  @override
  String get noAmalLoggedYet => 'এখনও কোনো আমল লগ হয়নি';

  @override
  String get freshStartMessage =>
      'আজ নতুন শুরু। প্রথম আমলটা টিক দিন - একটা হলেও হবে।';

  @override
  String get logTodayAmal => 'আজকের আমল লগ করুন';

  @override
  String get joinCommunity => 'কমিউনিটিতে যোগ দিন';

  @override
  String get joinCommunitySubtitle =>
      'আজকের কমিউনিটি শিট দেখুন, সবার সাথে মোটিভেটেড থাকুন।';

  @override
  String get openCommunity => 'কমিউনিটি খুলুন';

  @override
  String get signInTagline => 'প্রতিদিনের আমল, একসাথে';

  @override
  String get continueWithGoogle => 'Google দিয়ে কন্টিনিউ';

  @override
  String get continueAsGuest => 'গেস্ট হিসেবে কন্টিনিউ';

  @override
  String get continueTerms =>
      'কন্টিনিউ করলে আমাদের টার্মস ও প্রাইভেসিতে সম্মতি দিচ্ছেন।';

  @override
  String googleSignInFailed(Object error) {
    return 'Google লগইন ব্যর্থ: $error';
  }

  @override
  String guestSignInFailed(Object error) {
    return 'গেস্ট লগইন ব্যর্থ: $error';
  }

  @override
  String get skip => 'স্কিপ';

  @override
  String get pleaseWait => 'একটু অপেক্ষা করুন...';

  @override
  String get getStarted => 'শুরু করুন';

  @override
  String get next => 'পরেরটা';

  @override
  String get howAmolLoggingWorksTitle => 'দিন কীভাবে গণনা হয়';

  @override
  String get howAmolLoggingWorksBody =>
      'এখানে দিন গণনা হয় ক্যালেন্ডার অনুযায়ী - রাত ১২টায় শুরু, রাত ১১টা ৫৯ মিনিটে শেষ। তাই আজকের আমল রাত ১২টার আগেই লগ করুন; এর পরে লগ করলে তা পরের দিনের হিসাবে যাবে।';

  @override
  String get buildDailyHabitTitle => 'প্রতিদিনের আমল গড়ে তুলুন';

  @override
  String get buildDailyHabitBody =>
      'প্রতিদিন ৯টি গুরুত্বপূর্ণ আমল ট্র্যাক করুন—ফরজ, সুন্নাহ, আযকার, কুরআনসহ আরও অনেক কিছু। ধারাবাহিকতাই সফলতার চাবিকাঠি।';

  @override
  String get streaksKeepYouGoingTitle => 'স্ট্রিক ধরে রাখুন';

  @override
  String get streaksKeepYouGoingBody =>
      'প্রতিদিন অন্তত একটি আমল লগ করুন। রাত ১২টার আগে লগ করলে আপনার স্ট্রিক ও অগ্রগতি বজায় থাকবে।';

  @override
  String get setupProfileTitle => 'প্রোফাইল সেটআপ করুন';

  @override
  String get setupProfileBody =>
      'নাম ও প্রাইভেসি সেট করে কমিউনিটিতে যুক্ত হন এবং আপনার অগ্রগতি শেয়ার করুন।';

  @override
  String get starter => 'স্টার্টার';

  @override
  String get habit => 'হ্যাবিট';

  @override
  String get devoted => 'ডিভোটেড';

  @override
  String get displayName => 'ডিসপ্লে নাম';

  @override
  String get yourName => 'আপনার নাম';

  @override
  String get showAnonymousCommunity => 'কমিউনিটিতে অ্যানোনিমাস দেখান';

  @override
  String get notificationsEnabled => 'নোটিফিকেশন চালু হয়েছে';

  @override
  String get allowNotifications => 'নোটিফিকেশন অ্যালাও করুন';

  @override
  String onboardingFailed(Object error) {
    return 'অনবোর্ডিং সম্পন্ন করা যায়নি: $error';
  }

  @override
  String get anonymous => 'Anonymous';

  @override
  String get user => 'User';

  @override
  String get daily => 'দৈনিক';

  @override
  String get streak => 'স্ট্রিক';

  @override
  String get historyDays => 'দিন';

  @override
  String get pointsAbbr => 'পয়েন্ট';

  @override
  String get you => 'আপনি';

  @override
  String get leaderboardBeFirstToday => 'আজ প্রথম লগটা আপনিই দিন!';

  @override
  String leaderboardYourRank(Object rank, Object score, Object stat) {
    return 'আপনার র‍্যাঙ্ক: #$rank · $score $stat';
  }

  @override
  String leaderboardYourRankNumber(int rank) {
    return 'আপনার র‍্যাঙ্ক: #$rank';
  }

  @override
  String get leaderboardLoadFailed =>
      'এই মুহূর্তে লিডারবোর্ড লোড করা যাচ্ছে না।';

  @override
  String get leaderboardNudgeKeepClimbing =>
      'চালিয়ে যান - প্রতিটি আমল গুরুত্বপূর্ণ।';

  @override
  String get leaderboardNudgeTop => 'আপনি টপে আছেন - ধারাবাহিক থাকুন।';

  @override
  String leaderboardNudgeBehindDays(Object behind) {
    return '২য় স্থানের থেকে $behind দিন পিছিয়ে - স্ট্রিক ধরে রাখুন।';
  }

  @override
  String leaderboardNudgeBehindPoints(Object behind) {
    return '২য় স্থানের থেকে $behind পয়েন্ট পিছিয়ে - আজ লগ করে গ্যাপ কমান।';
  }

  @override
  String leaderboardNudgeBehindFirstDays(Object behind) {
    return '১ম স্থানের থেকে $behind দিন পিছিয়ে - স্ট্রিক ধরে রাখুন।';
  }

  @override
  String leaderboardNudgeBehindFirstPoints(Object behind) {
    return '১ম স্থানের থেকে $behind পয়েন্ট পিছিয়ে - আজ লগ করে এগিয়ে যান।';
  }

  @override
  String get leaderboardQuizTab => 'ব্যাটেল';

  @override
  String get leaderboardQuizBeFirst => 'কুইজ পাস করার জন্য প্রথম হন!';

  @override
  String leaderboardNudgeBehindQuizPoints(Object behind) {
    return '২য় স্থানের থেকে $behind পয়েন্ট পিছিয়ে - আরও কুইজ পাস করে এগিয়ে যান।';
  }

  @override
  String leaderboardNudgeBehindFirstQuizPoints(Object behind) {
    return '১ম স্থানের থেকে $behind পয়েন্ট পিছিয়ে - আরও কুইজ পাস করে শীর্ষে উঠুন।';
  }

  @override
  String get leaderboardQuizAttempts => 'চেষ্টা';

  @override
  String leaderboardQuizStat(int points, int attempts) {
    return '$points পয়েন্ট · $attempts চেষ্টা';
  }

  @override
  String leaderboardYourRankQuiz(int rank, String stat) {
    return 'আপনার র‍্যাঙ্ক: #$rank · $stat';
  }

  @override
  String get leaderboardQuizTiebreakerHint =>
      'সমান পয়েন্টে কম চেষ্টায় এগিয়ে থাকবেন।';

  @override
  String get battleXp => 'পয়েন্ট';

  @override
  String get battleWinLabel => 'জয়';

  @override
  String get battleLossLabel => 'হার';

  @override
  String battleXpEarned(int score) {
    return '+$score পয়েন্ট';
  }

  @override
  String get history => 'হিস্টোরি';

  @override
  String get historyTabCommunityAmol => 'সাধারণ আমল';

  @override
  String get historyTabPersonalAmol => 'ব্যক্তিগত আমল';

  @override
  String get historyLoadFailed => 'হিস্টোরি লোড করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String historyConsistency(Object value) {
    return '$value% কনসিস্টেন্সি';
  }

  @override
  String get historyLoggedDays => 'লগ করা দিন';

  @override
  String historyOfDays(Object days) {
    return 'মোট $days দিনের মধ্যে';
  }

  @override
  String get historyAvgScore => 'গড় স্কোর';

  @override
  String get historyNoLogsYet => 'এখনও লগ নেই';

  @override
  String get historyThisMonth => 'এই মাসে';

  @override
  String get historyBestStreak => 'সেরা স্ট্রিক';

  @override
  String get historyStartLogging => 'হিস্টোরি তৈরি করতে আজ থেকে লগ শুরু করুন';

  @override
  String get historyPreAccountDimDates =>
      'ম্লান তারিখগুলো আপনার অ্যাকাউন্ট তৈরির আগের।';

  @override
  String get historyWeakestAmal => 'সবচেয়ে দুর্বল আমল';

  @override
  String historyWeakestAmalDetail(Object label, Object days) {
    return '$label - এই মাসে $days দিন মিস হয়েছে';
  }

  @override
  String get historyFull => 'পূর্ণ';

  @override
  String get historyPartial => 'আংশিক';

  @override
  String get historyMiss => 'মিস';

  @override
  String get dayDetailTitle => 'দিনের বিস্তারিত';

  @override
  String get dayDetailLoadFailed => 'এই দিনের তথ্য লোড করা যায়নি।';

  @override
  String get readOnly => 'শুধু দেখুন';

  @override
  String get score => 'স্কোর';

  @override
  String get outOf100 => '১০০ এর মধ্যে';

  @override
  String get dayDetailStreakThatDay => 'সেদিনের স্ট্রিক';

  @override
  String get dayDetailNotStored => 'সংরক্ষিত নেই';

  @override
  String get amal => 'আমল';

  @override
  String get dayDetailNoLogForDay => 'এই হিজরি দিনের জন্য কোনো লগ সাবমিট হয়নি।';

  @override
  String get dayDetailLockedPastDays =>
      'লকড — অ্যাকাউন্ট তৈরি হওয়ার আগের দিনগুলো এডিট করা যাবে না।';

  @override
  String get editDayAmal => 'এই দিনের আমল সম্পাদনা করুন';

  @override
  String get dayDetailTodayGoHome => 'আজকের আমল লগ করতে হোম স্ক্রীনে যান';

  @override
  String get dayDetailGoToHome => 'হোমে যান';

  @override
  String get editTodayAmal => 'আজকের আমল সম্পাদনা করুন';

  @override
  String memberSince(Object year) {
    return '$year সাল থেকে মেম্বার';
  }

  @override
  String get best => 'সেরা';

  @override
  String get avg => 'গড়';

  @override
  String get thisWeek => 'এই সপ্তাহ';

  @override
  String get anonymousEnabled => 'অ্যানোনিমাস চালু';

  @override
  String get realNameVisible => 'আসল নাম দেখা যাচ্ছে';

  @override
  String get badges => 'ব্যাজ';

  @override
  String get communityUpper => 'কমিউনিটি';

  @override
  String get community => 'কমিউনিটি';

  @override
  String get sheet => 'শিট';

  @override
  String get feed => 'ফিড';

  @override
  String get offlineShowingLatest => 'অফলাইন - সর্বশেষ ডেটা দেখানো হচ্ছে।';

  @override
  String get date => 'তারিখ';

  @override
  String get searchByName => 'নাম দিয়ে সার্চ করুন';

  @override
  String get logTodayToAppear => 'এখানে দেখাতে আজ লগ করুন';

  @override
  String get noLogsForDay => 'এই দিনে কোনো লগ পাওয়া যায়নি';

  @override
  String get noMoreRows => 'আর কেউ নেই';

  @override
  String get unableLoadActivityFeed => 'অ্যাক্টিভিটি ফিড লোড করা যায়নি।';

  @override
  String get noActivityYet =>
      'এখনও কোনো অ্যাক্টিভিটি নেই। কমিউনিটি আপডেট এখানে দেখাবে।';

  @override
  String get userProfile => 'ইউজার প্রোফাইল';

  @override
  String get profileUnavailable => 'এই প্রোফাইলটি পাওয়া যাচ্ছে না।';

  @override
  String get communityMember => 'কমিউনিটি মেম্বার';

  @override
  String get selected => 'সিলেক্টেড';

  @override
  String get todaysAmal => 'আজকের আমল';

  @override
  String get communityAmolInfoTitle => 'আজকের আমল কীভাবে কাজ করে';

  @override
  String get communityAmolInfoBody1 =>
      'এগুলো কমিউনিটি আমল। সম্পন্ন করলে স্কোর, স্ট্রিক ও লিডারবোর্ডে যোগ হয়।';

  @override
  String get communityAmolInfoBody2 =>
      'সুইচ বা গণনা দিয়ে চিহ্নিত করে সেভ করুন। সেভের পর তালিকা শুধু পড়া যাবে।';

  @override
  String get communityAmolInfoBody3 =>
      'কিছু বদলাতে চাইলে পেন্সিল আইকনে ট্যাপ করে আজকের আমল এডিট করুন।';

  @override
  String get communityAmolInfoBody4 =>
      'অগ্রগতি দেখতে হিস্টোরি, মাই রিপোর্ট বা মাই প্রোফাইলে যান।';

  @override
  String get communityAmolInfoBody5 =>
      'আগের কোনো দিনে ভুল হলে বা আমল দিতে ভুলে গেলে হিস্টোরি থেকে সেই তারিখে ট্যাপ করে এডিট করতে পারবেন।';

  @override
  String amalOnDate(Object date) {
    return '$date তারিখের আমল';
  }

  @override
  String get last7Days => 'শেষ ৭ দিন';

  @override
  String get profileSettings => 'প্রোফাইল সেটিংস';

  @override
  String get saving => 'সেভ হচ্ছে...';

  @override
  String get saveProfile => 'প্রোফাইল সেভ করুন';

  @override
  String get sending => 'পাঠানো হচ্ছে...';

  @override
  String get sendDua => 'দোয়া পাঠান';

  @override
  String get alreadySentDuaToday => 'আজকে আপনি ইতিমধ্যে দোয়া পাঠিয়েছেন';

  @override
  String get communityMemberSentDua =>
      'কমিউনিটি থেকে কেউ আপনাকে দোয়া পাঠিয়েছে 🤲';

  @override
  String duaFromSender(Object name) {
    return '$name আপনাকে দোয়া পাঠিয়েছেন 🤲';
  }

  @override
  String get duaSent => 'দোয়া পাঠানো হয়েছে ✓';

  @override
  String get noRecentLogs => 'সাম্প্রতিক কোনো লগ নেই।';

  @override
  String get friendsUpper => 'ফ্রেন্ডস';

  @override
  String get together => 'একসাথে';

  @override
  String get invite => 'ইনভাইট';

  @override
  String get activityFeed => 'অ্যাক্টিভিটি ফিড';

  @override
  String get yourGroup => 'আপনার গ্রুপ';

  @override
  String get manage => 'ম্যানেজ';

  @override
  String groupMembersDesc(Object count, Object desc) {
    return '$count জন ভাই · $desc';
  }

  @override
  String get viewSheetArrow => 'শিট দেখুন →';

  @override
  String get done => 'সম্পন্ন';

  @override
  String get pending => 'অপেক্ষমাণ';

  @override
  String get inviteAndJoin => 'ইনভাইট ও জয়েন';

  @override
  String get yourInviteCode => 'আপনার ইনভাইট কোড';

  @override
  String get inviteCodeValid => 'ভ্যালিড · ৫ জন ভাই জয়েন করতে পারবেন';

  @override
  String get inviteCodeCopied => 'ইনভাইট কোড কপি হয়েছে';

  @override
  String get copyCode => 'কোড কপি';

  @override
  String get shareLink => 'লিংক শেয়ার';

  @override
  String get joinGroupUpper => 'গ্রুপে জয়েন করুন';

  @override
  String get enterInviteCode => 'ইনভাইট কোড লিখুন';

  @override
  String get joinedMock => 'জয়েন হয়েছে (মক)';

  @override
  String get joinGroup => 'গ্রুপে জয়েন করুন';

  @override
  String get friend => 'ফ্রেন্ড';

  @override
  String get topScorer => 'টপ স্কোরার';

  @override
  String get duaSentMock => 'দোয়া পাঠানো হয়েছে (মক)';

  @override
  String get remove => 'রিমুভ';

  @override
  String get group => 'গ্রুপ';

  @override
  String get admin => 'অ্যাডমিন';

  @override
  String get inviteCodeUpper => 'ইনভাইট কোড';

  @override
  String get copy => 'কপি';

  @override
  String get share => 'শেয়ার';

  @override
  String get refresh => 'রিফ্রেশ';

  @override
  String get members => 'মেম্বারস';

  @override
  String get groupSettings => 'গ্রুপ সেটিংস';

  @override
  String get publicLeaderboard => 'পাবলিক লিডারবোর্ড';

  @override
  String get publicLeaderboardSubtitle => 'সব মেম্বার র‍্যাঙ্ক দেখতে পারবে';

  @override
  String get quietHoursActive => 'নোটিফিকেশন বিরতি চালু';

  @override
  String get quietHoursActiveSubtitle => 'রাতে নোটিফিকেশন মিউট থাকবে';

  @override
  String get deleteGroup => 'গ্রুপ ডিলিট';

  @override
  String get deleteThisGroup => 'এই গ্রুপ ডিলিট করবেন?';

  @override
  String get deleteGroupWarning =>
      'সব মেম্বার অ্যাক্সেস হারাবে। এটা আর ফেরানো যাবে না।';

  @override
  String get delete => 'ডিলিট করুন';

  @override
  String dayStreak(Object days) {
    return '$days দিন';
  }

  @override
  String get groupSheet => 'গ্রুপ শিট';

  @override
  String allActiveToday(Object count) {
    return 'আজ $count জন অ্যাক্টিভ';
  }

  @override
  String get groupStreak => 'গ্রুপ স্ট্রিক';

  @override
  String get groupAvg => 'গ্রুপ গড়';

  @override
  String get memberUpper => 'মেম্বার';

  @override
  String get numericLegend => 'সংখ্যা (ফরজ, তাকবির)';

  @override
  String get homeOfflineSyncMessage =>
      'অফলাইন - আপনার লগ এই ডিভাইসে সেভ থাকবে, ইন্টারনেট এলে অটো সিঙ্ক হবে।';

  @override
  String get loggedToday => 'আজ লগ করা হয়েছে ✓';

  @override
  String get markAllDone => 'সবগুলো সম্পন্ন';

  @override
  String get deselectAll => 'সবগুলো বাতিল';

  @override
  String get submitTodaysLog => 'আজকের লগ সাবমিট করুন';

  @override
  String get saveTodaysAmal => 'আজকের আমল সংরক্ষণ করুন';

  @override
  String draftSavedTapSaveToFinish(Object saveButton) {
    return 'খসড়া সংরক্ষিত। আজকের হিসাব শেষ করতে \"$saveButton\" চাপুন।';
  }

  @override
  String get completeAllAmalAutoSave =>
      'আজকের আমল সংরক্ষণ করতে উপরের সব আমল সম্পন্ন করুন।';

  @override
  String get amalAutoSaving => 'আজকের আমল সংরক্ষণ হচ্ছে…';

  @override
  String get progressAutosavedHint =>
      'আপনার অগ্রগতি খসড়া হিসেবে অটো সেভ হচ্ছে।';

  @override
  String get welcomeUpper => 'স্বাগতম';

  @override
  String get firstAmalStartsToday => 'আপনার প্রথম আমল আজ থেকেই শুরু।';

  @override
  String get onFire => 'দারুণ চলছে';

  @override
  String bestStreakKeepGoing(Object days) {
    return 'সেরা: $days দিন · চালিয়ে যান';
  }

  @override
  String get todaysProgress => 'আজকের প্রগ্রেস';

  @override
  String scoreOutOfPoints(Object score, Object max) {
    return '$score / $max পয়েন্ট';
  }

  @override
  String get outOf100Compact => '/১০০';

  @override
  String get weekdayMon => 'সো';

  @override
  String get weekdayTue => 'ম';

  @override
  String get weekdayWed => 'মং';

  @override
  String get weekdayThu => 'বু';

  @override
  String get weekdayFri => 'বৃ';

  @override
  String get weekdaySat => 'শু';

  @override
  String get weekdaySun => 'শ';

  @override
  String get dayCompleteSubtitle => 'আজকের আমল সফলভাবে সম্পন্ন করেছেন।';

  @override
  String pointsEarned(Object points) {
    return '+$points পয়েন্ট অর্জন';
  }

  @override
  String get hadithOfDay => 'আজকের হাদিস';

  @override
  String get todaysSummary => 'আজকের সারাংশ';

  @override
  String get backToHome => 'হোমে ফিরে যান';

  @override
  String pointsValue(Object points) {
    return '$points পয়েন্ট';
  }

  @override
  String get tapScreenToJump => 'স্ক্রিনে ট্যাপ করে দ্রুত যান (UI টেস্টিং)';

  @override
  String get badgeThreeDaysTitle => '৩ দিনের স্ট্রিক';

  @override
  String get badgeThreeDaysDesc => 'টানা ৩ দিন আমল সম্পন্ন করুন।';

  @override
  String get badgeSevenDaysTitle => '৭ দিনের স্ট্রিক';

  @override
  String get badgeSevenDaysDesc => 'টানা ৭ দিন আমল সম্পন্ন করুন।';

  @override
  String get badgeFourteenDaysTitle => '১৪ দিনের স্ট্রিক';

  @override
  String get badgeFourteenDaysDesc => 'টানা ১৪ দিন আমল সম্পন্ন করুন।';

  @override
  String get badgeThirtyDaysTitle => '৩০ দিনের স্ট্রিক';

  @override
  String get badgeThirtyDaysDesc => 'টানা ৩০ দিন আমল সম্পন্ন করুন।';

  @override
  String get badgeSixtyDaysTitle => '৬০ দিনের স্ট্রিক';

  @override
  String get badgeSixtyDaysDesc => 'টানা ৬০ দিন আমল সম্পন্ন করুন।';

  @override
  String get badgeHundredDaysTitle => '১০০ দিনের স্ট্রিক';

  @override
  String get badgeHundredDaysDesc => 'টানা ১০০ দিন আমল সম্পন্ন করুন।';

  @override
  String get badgeTopCommunityTitle => 'কমিউনিটির টপ';

  @override
  String get badgeTopCommunityDesc => 'গ্লোবাল সাপ্তাহিক লিডারবোর্ডে #১ হন।';

  @override
  String get badgePerfectWeekTitle => 'পারফেক্ট সপ্তাহ';

  @override
  String get badgePerfectWeekDesc => 'টানা ৭ দিন ৮০+ স্কোর করুন।';

  @override
  String get badgeCourseGraduateTitle => 'কোর্স গ্র্যাজুয়েট';

  @override
  String get badgeCourseGraduateDesc =>
      'একটি সিলেবাস কোর্সের সব পাঠ সম্পন্ন করুন।';

  @override
  String get exitAppTitle => 'অ্যাপ বন্ধ করবে?';

  @override
  String get exitAppConfirm => 'আজকের আমল লগ করা হয়েছে কি?';

  @override
  String get exitAppStay => 'থাকো';

  @override
  String get exitApp => 'বন্ধ করো';

  @override
  String get dhikrCounter => 'দুআ ও জিকির কাউন্টার';

  @override
  String get subhanAllah => 'সুবহানাল্লাহ';

  @override
  String get alhamdulillah => 'আলহামদুলিল্লাহ';

  @override
  String get allahuAkbar => 'আল্লাহু আকবার';

  @override
  String dhikrTarget(int count) {
    return 'লক্ষ্য: $count';
  }

  @override
  String get dhikrCount => 'গণনা';

  @override
  String get dhikrCompleted => 'সম্পন্ন!';

  @override
  String get dhikrReset => 'রিসেট';

  @override
  String get dhikrCustom => 'কাস্টম';

  @override
  String get dhikrAddCustom => 'কাস্টম জিকির যোগ করুন';

  @override
  String get dhikrAdd => 'যোগ';

  @override
  String get dhikrCustomName => 'জিকিরের নাম';

  @override
  String get dhikrCustomTarget => 'লক্ষ্য সংখ্যা';

  @override
  String get dhikrTodaySessions => 'আজকের সম্পন্ন জিকির';

  @override
  String get dhikrNoSessions => 'আজ এখনো কোনো জিকির সম্পন্ন হয়নি।';

  @override
  String get dhikrSelectDhikr => 'জিকির নির্বাচন করুন';

  @override
  String get dhikrShortcutSubtitle =>
      'সুবহানাল্লাহ, আলহামদুলিল্লাহ ও আরও গণনা করুন';

  @override
  String get dhikrTapToCount => 'গণনার জন্য ট্যাপ করুন';

  @override
  String get dhikrNameRequired => 'জিকিরের নাম লিখুন।';

  @override
  String get dhikrTargetInvalid => 'লক্ষ্য কমপক্ষে ১ হতে হবে।';

  @override
  String get dhikrDuplicateName => 'এই নামে একটি জিকির ইতিমধ্যে আছে।';

  @override
  String get asmaUlHusna => 'আসমাউল হুসনা';

  @override
  String get husnaSubtitle => 'আল্লাহর ৯৯টি নাম';

  @override
  String husnaLearnedCount(int learned) {
    return '৯৯টির মধ্যে $learnedটি শিখেছেন';
  }

  @override
  String get husnaMarkLearned => 'শিখেছি হিসেবে চিহ্নিত করুন';

  @override
  String get husnaMarkNotLearned => 'চিহ্ন সরান';

  @override
  String get husnaQuiz => 'কুইজ মোড';

  @override
  String get husnaQuizQuestion => 'এই অর্থ কোন নামের?';

  @override
  String get husnaQuizCorrect => 'সঠিক!';

  @override
  String get husnaQuizWrong => 'ভুল';

  @override
  String husnaQuizScore(int score, int total) {
    return 'স্কোর: $score / $total';
  }

  @override
  String get husnaQuizFinished => 'কুইজ সম্পন্ন';

  @override
  String get husnaNoNamesLearned => 'কুইজ খুলতে আগে কমপক্ষে ৪টি নাম শিখুন';

  @override
  String husnaNumber(int number) {
    return '#$number';
  }

  @override
  String get husnaBenefit => 'চিন্তা';

  @override
  String get husnaMeaning => 'অর্থ';

  @override
  String get husnaNextQuestion => 'পরবর্তী';

  @override
  String get husnaStartQuiz => 'কুইজ শুরু';

  @override
  String get husnaRetryQuiz => 'আবার চেষ্টা';

  @override
  String get husnaSearch => 'নাম খুঁজুন...';

  @override
  String get husnaFilterAll => 'সব';

  @override
  String get husnaFilterLearned => 'শিখেছি';

  @override
  String get husnaFilterNotLearned => 'শিখিনি';

  @override
  String husnaQuizProgress(int current, int total) {
    return 'প্রশ্ন $current / $total';
  }

  @override
  String get husnaQuizExcellent => 'চমৎকার!';

  @override
  String get husnaQuizGoodEffort => 'ভালো চেষ্টা!';

  @override
  String get husnaQuizKeepLearning => 'শেখা চালিয়ে যান!';

  @override
  String get husnaSwipeHint => 'পরের নাম দেখতে সোয়াইপ করুন';

  @override
  String get husnaPronunciation => 'উচ্চারণ';

  @override
  String husnaCorrectAnswer(String name) {
    return 'সঠিক উত্তর: $name';
  }

  @override
  String get announcementDismiss => 'বুঝেছি';

  @override
  String get announcementTypeReminder => 'রিমাইন্ডার';

  @override
  String get announcementTypeAnnouncement => 'ঘোষণা';

  @override
  String get announcementTypeDua => 'দোয়া';

  @override
  String get announcementTypeHadith => 'হাদিস';

  @override
  String get adminSectionTitle => 'অ্যাডমিন';

  @override
  String get adminUsersTitle => 'অ্যাডমিন পরিচালনা';

  @override
  String get searchUserEmail => 'ইমেইল দিয়ে ইউজার খুঁজুন...';

  @override
  String get userRoleUpdated => 'ইউজার রোল সফলভাবে আপডেট করা হয়েছে';

  @override
  String get adminAnnouncementsTitle => 'ঘোষণা';

  @override
  String get adminAmalFieldsTitle => 'আমল ফিল্ড';

  @override
  String get adminHomeBannersTitle => 'হোম ব্যানার কনফিগ';

  @override
  String get adminShowReminderCard => 'হোম রিমাইন্ডার কার্ড দেখান';

  @override
  String get adminShowBattleBanner => 'ব্যাটল টিজার ব্যানার দেখান';

  @override
  String get adminBannersSaved => 'ব্যানার কনফিগ সেভ হয়েছে।';

  @override
  String get adminAmalFieldFormCreate => 'আমল ফিল্ড তৈরি';

  @override
  String get adminAmalFieldFormEdit => 'আমল ফিল্ড সম্পাদনা';

  @override
  String get adminAmalFieldId => 'ফিল্ড ID';

  @override
  String get adminAmalFieldLabelEn => 'লেবেল (ইংরেজি)';

  @override
  String get adminAmalFieldLabelBn => 'লেবেল (বাংলা, ঐচ্ছিক)';

  @override
  String get adminAmalFieldSublabelEn => 'বিবরণ (ইংরেজি)';

  @override
  String get adminAmalFieldSublabelBn => 'বিবরণ (বাংলা, ঐচ্ছিক)';

  @override
  String get adminAmalFieldPoints => 'পয়েন্ট';

  @override
  String get adminAmalFieldMaxValue => 'সর্বোচ্চ মান';

  @override
  String get adminAmalFieldOrder => 'প্রদর্শন ক্রম';

  @override
  String get adminAmalFieldTypeBoolean => 'হ্যাঁ / না';

  @override
  String get adminAmalFieldTypeNumeric => 'সংখ্যাসূচক';

  @override
  String get adminAmalFieldIdRequired => 'ফিল্ড ID প্রয়োজন।';

  @override
  String get adminAmalFieldIdInvalid =>
      'ছোট হাতের অক্ষর, সংখ্যা ও আন্ডারস্কোর ব্যবহার করুন।';

  @override
  String get adminAmalFieldLabelRequired => 'ইংরেজি লেবেল প্রয়োজন।';

  @override
  String get adminAmalFieldPointsInvalid =>
      'পয়েন্ট ০ থেকে ১০০ এর মধ্যে হতে হবে।';

  @override
  String get adminAmalFieldMaxValueInvalid => 'সর্বোচ্চ মান কমপক্ষে ১ হতে হবে।';

  @override
  String get adminAmalFieldOrderInvalid => 'ক্রম ০ বা তার বেশি হতে হবে।';

  @override
  String get adminAmalFieldSaved => 'আমল ফিল্ড সংরক্ষিত হয়েছে।';

  @override
  String get adminAmalFieldSaveFailed => 'আমল ফিল্ড সংরক্ষণ করা যায়নি।';

  @override
  String get adminAmalFieldToggleFailed => 'আমল ফিল্ড আপডেট করা যায়নি।';

  @override
  String get adminAmalFieldIdImmutable =>
      'তৈরির পর ফিল্ড ID পরিবর্তন করা যাবে না।';

  @override
  String get adminAmalFieldPreviewRequired =>
      'প্রিভিউ করতে ইংরেজি লেবেল লিখুন।';

  @override
  String get adminAmalFieldEmptyList => 'এখনো কোনো আমল ফিল্ড নেই। + চাপুন।';

  @override
  String get adminAmalFieldsLoadFailed => 'আমল ফিল্ড লোড করা যায়নি।';

  @override
  String get adminAmalFieldIdentitySection => 'পরিচয়';

  @override
  String get adminAmalFieldLabelsSection => 'লেবেল';

  @override
  String get adminAmalFieldScoringSection => 'স্কোরিং';

  @override
  String get adminAmalFieldDisplaySection => 'প্রদর্শন';

  @override
  String get adminAmalFieldIconSection => 'আইকন';

  @override
  String get adminAmalFieldIconSourceFa => 'ফন্ট অসাম';

  @override
  String get adminAmalFieldIconSourceMaterial => 'ম্যাটেরিয়াল';

  @override
  String get adminAmalFieldIconClear => 'আইকন মুছুন';

  @override
  String get adminAmalFieldExpandable => 'নামাজের সার্কেল এক্সপ্যানশন';

  @override
  String get adminAmalFieldExpandableSubtitle =>
      'দ্রুত ট্র্যাকিংয়ের জন্য পাঁচটি নামাজের সার্কেলসহ একটি ড্রপডাউন দেখান। সংখ্যাসূচক ফিল্ড ও সর্বোচ্চ মান ৫ প্রয়োজন।';

  @override
  String adminAmalFieldTileSubtitle(
    String id,
    String type,
    String points,
    int order,
  ) {
    return '$id · $type · $points · #$order';
  }

  @override
  String get adminStatusLive => 'লাইভ';

  @override
  String get adminStatusScheduled => 'নির্ধারিত';

  @override
  String get adminStatusExpired => 'মেয়াদোত্তীর্ণ';

  @override
  String get adminStatusOff => 'বন্ধ';

  @override
  String get adminFormType => 'ধরন';

  @override
  String get adminFormTitle => 'শিরোনাম';

  @override
  String get adminFormMessage => 'বার্তা';

  @override
  String get adminFormArabicText => 'আরবি টেক্সট (ঐচ্ছিক)';

  @override
  String get adminFormImageUrl => 'ছবির URL (ঐচ্ছিক)';

  @override
  String get adminFormActionUrl => 'অ্যাকশন URL (ঐচ্ছিক)';

  @override
  String get adminFormActionLabel => 'বাটনের টেক্সট (ঐচ্ছিক)';

  @override
  String get announcementActionDefault => 'খুলুন';

  @override
  String get adminFormActive => 'সক্রিয়';

  @override
  String get adminFormShowOnce => 'প্রতি ব্যবহারকারীকে একবার দেখান';

  @override
  String get adminFormStartsAt => 'শুরু সময়';

  @override
  String get adminFormExpiresAt => 'শেষ সময়';

  @override
  String get adminFormPreview => 'প্রিভিউ';

  @override
  String get adminFormSave => 'সংরক্ষণ';

  @override
  String get adminFormClearDate => 'মুছুন';

  @override
  String get adminFormCreateTitle => 'ঘোষণা তৈরি করুন';

  @override
  String get adminFormEditTitle => 'ঘোষণা সম্পাদনা';

  @override
  String get adminFormTitleRequired => 'শিরোনাম প্রয়োজন।';

  @override
  String get adminFormMessageRequired => 'বার্তা প্রয়োজন।';

  @override
  String get adminFormSaved => 'ঘোষণা সংরক্ষিত হয়েছে।';

  @override
  String get adminDeleteTitle => 'ঘোষণা মুছবেন?';

  @override
  String get adminDeleteConfirm => 'এটি পূর্বাবস্থায় ফেরানো যাবে না।';

  @override
  String get adminEmptyList => 'এখনো কোনো ঘোষণা নেই। + চাপুন।';

  @override
  String get adminNotAuthorized => 'আপনার এই স্ক্রিনে প্রবেশের অনুমতি নেই।';

  @override
  String get adminLoadFailed => 'ঘোষণা লোড করা যায়নি।';

  @override
  String get adminSaveFailed => 'ঘোষণা সংরক্ষণ করা যায়নি।';

  @override
  String get adminDeleteFailed => 'ঘোষণা মুছে ফেলা যায়নি।';

  @override
  String get adminToggleFailed => 'ঘোষণা আপডেট করা যায়নি।';

  @override
  String get homeReminderTitle => 'দিনের হিসাব বদলেছে';

  @override
  String get homeReminderBody =>
      'দিনের হিসাব আমরা বদলেছি। আগে এক দিন ধরা হতো **মাগরিব থেকে পরের মাগরিব** পর্যন্ত। এখন থেকে এক দিন **রাত ১২টা থেকে রাত ১১টা ৫৯ মিনিট** পর্যন্ত, ঠিক আপনার ফোনের তারিখের মতো। তাই আজকের আমল রাত ১২টার আগেই লগ করুন - স্ট্রিক, রিপোর্টসহ সব হিসাব এখন এই নিয়মেই চলবে।';

  @override
  String get seeMore => 'আরও দেখুন';

  @override
  String get adminDateRangeInvalid => 'শেষ সময় শুরুর সময়ের পরে হতে হবে।';

  @override
  String get adminPreviewRequired => 'প্রিভিউ করতে শিরোনাম ও বার্তা লিখুন।';

  @override
  String get adminPushNotificationTitle => 'পুশ নোটিফিকেশন';

  @override
  String get adminPushScreenTitle => 'পুশ পাঠান';

  @override
  String get adminPushTitle => 'শিরোনাম';

  @override
  String get adminPushMessage => 'বার্তা';

  @override
  String get adminPushType => 'ধরন';

  @override
  String get adminPushTypeSyllabusCourse => 'সিলেবাস কোর্স';

  @override
  String get adminPushTypeSyllabusReview => 'অধ্যয়ন পুনরালোচনা';

  @override
  String get adminPushTitleRequired => 'শিরোনাম প্রয়োজন।';

  @override
  String get adminPushMessageRequired => 'বার্তা প্রয়োজন।';

  @override
  String get adminPushSend => 'সকল ব্যবহারকারীকে পাঠান';

  @override
  String get adminPushSent => 'নোটিফিকেশন সফলভাবে পাঠানো হয়েছে।';

  @override
  String get adminPushFailed => 'নোটিফিকেশন পাঠাতে ব্যর্থ।';

  @override
  String get adminPushGatewayNotConfigured => 'পুশ গেটওয়ে কনফিগার করা নেই।';

  @override
  String get adminPushGatewayKeyMissing =>
      'গেটওয়ে কী নেই। --dart-define=DUA_PUSH_GATEWAY_KEY=your_key দিয়ে চালান';

  @override
  String get adminPushAudience => 'প্রাপক';

  @override
  String get adminPushBroadcast => 'সকল ব্যবহারকারী';

  @override
  String get adminPushSingleUser => 'নির্দিষ্ট ব্যবহারকারী';

  @override
  String get adminPushSearchUser => 'ইমেইল বা নাম দিয়ে খুঁজুন…';

  @override
  String get adminPushNoUsersFound => 'কোনো ব্যবহারকারী পাওয়া যায়নি';

  @override
  String get adminPushUserSelected => 'নির্বাচিত ব্যবহারকারী';

  @override
  String adminPushSendToUser(String name) {
    return '$name-কে পাঠান';
  }

  @override
  String get adminPushSelectUser => 'একজন ব্যবহারকারী বেছে নিন';

  @override
  String get adminCoursesTitle => 'কোর্স';

  @override
  String get adminCourseCreateTitle => 'কোর্স তৈরি';

  @override
  String get adminCourseEditTitle => 'কোর্স সম্পাদনা';

  @override
  String get adminCourseEmptyList => 'এখনো কোনো কোর্স নেই। + চাপুন।';

  @override
  String get adminCourseLoadFailed => 'কোর্স লোড করা যায়নি।';

  @override
  String get adminCourseDeleteTitle => 'কোর্স মুছবেন?';

  @override
  String get adminCourseDeleteFailed => 'কোর্স মুছে ফেলা যায়নি।';

  @override
  String get adminCoursePublishFailed => 'কোর্স স্ট্যাটাস আপডেট করা যায়নি।';

  @override
  String get adminCourseFormSaved => 'কোর্স সংরক্ষিত হয়েছে।';

  @override
  String get adminCoursePublishedPushTitle => 'নতুন কোর্স উপলব্ধ';

  @override
  String adminCoursePublishedPushMessage(String title) {
    return 'একটি নতুন সিলেবাস কোর্স প্রকাশিত হয়েছে: $title। এনরোল করতে সিলেবাস খুলুন।';
  }

  @override
  String get adminCourseManageLessons => 'পাঠ পরিচালনা';

  @override
  String get adminCourseDescription => 'বিবরণ';

  @override
  String get adminCourseDescriptionRequired => 'বিবরণ প্রয়োজন।';

  @override
  String get adminCourseCoverUrl => 'কভার ছবির URL (ঐচ্ছিক)';

  @override
  String get adminCourseTags => 'ট্যাগ (কমা দিয়ে)';

  @override
  String get adminCourseModerators => 'মডারেটর ইমেইল (কমা দিয়ে)';

  @override
  String get adminCourseDetailsSection => 'কোর্স বিবরণ';

  @override
  String get adminCourseModeratorsSection => 'মডারেটর';

  @override
  String get adminCourseStatusSection => 'স্ট্যাটাস';

  @override
  String get adminCourseStatusPublished => 'প্রকাশিত';

  @override
  String get adminCourseStatusDraft => 'খসড়া';

  @override
  String get adminLessonsTitle => 'পাঠ';

  @override
  String get adminLessonsSubtitle => 'টেনে সাজান। প্রস্তুত হলে প্রকাশ করুন।';

  @override
  String get adminLessonCreateTitle => 'পাঠ যোগ';

  @override
  String get adminLessonEditTitle => 'পাঠ সম্পাদনা';

  @override
  String get adminLessonEmptyList => 'এখনো কোনো পাঠ নেই। + চাপুন।';

  @override
  String get adminLessonLoadFailed => 'পাঠ লোড করা যায়নি।';

  @override
  String get adminLessonDeleteTitle => 'পাঠ মুছবেন?';

  @override
  String get adminLessonDeleteFailed => 'পাঠ মুছে ফেলা যায়নি।';

  @override
  String get adminLessonReorderFailed => 'পাঠের ক্রম সংরক্ষণ করা যায়নি।';

  @override
  String get adminLessonFormSaved => 'পাঠ সংরক্ষিত হয়েছে।';

  @override
  String get adminLessonDetailsSection => 'পাঠ বিবরণ';

  @override
  String get adminLessonResourceType => 'রিসোর্স ধরন';

  @override
  String get adminLessonTypeYoutube => 'YouTube';

  @override
  String get adminLessonTypePdf => 'PDF';

  @override
  String get adminLessonTypeLink => 'লিংক';

  @override
  String get adminLessonTypeText => 'টেক্সট';

  @override
  String get adminLessonTypeAudio => 'অডিও';

  @override
  String get adminLessonAudioUrl => 'অডিও ফাইল URL (MP3/M4A)';

  @override
  String get adminLessonAudioUrlInvalid =>
      'বৈধ http(s) URL দিন যা .mp3 বা .m4a দিয়ে শেষ হয়।';

  @override
  String get adminLessonYoutubeUrl => 'YouTube URL';

  @override
  String get adminLessonPdfUrl => 'PDF URL';

  @override
  String get adminLessonLinkUrl => 'লিংক URL';

  @override
  String get adminLessonTextContent => 'টেক্সট বিষয়বস্তু';

  @override
  String get adminLessonResourceUrlRequired =>
      'রিসোর্স URL বা বিষয়বস্তু প্রয়োজন।';

  @override
  String get adminLessonThumbnailUrl => 'থাম্বনেইল URL (ঐচ্ছিক)';

  @override
  String get adminLessonDuration => 'সময়কাল (মিনিট, ঐচ্ছিক)';

  @override
  String get adminLessonPublished => 'প্রকাশিত';

  @override
  String get adminQuizTitle => 'কুইজ';

  @override
  String get adminQuizCreateTitle => 'কুইজ তৈরি';

  @override
  String get adminQuizEditTitle => 'কুইজ সম্পাদনা';

  @override
  String get adminQuizFormSaved => 'কুইজ সংরক্ষিত হয়েছে।';

  @override
  String get adminQuizDetailsSection => 'কুইজ সেটিংস';

  @override
  String get adminQuizLinkedLesson => 'সংযুক্ত পাঠ (ঐচ্ছিক)';

  @override
  String get adminQuizScopeCourse => 'কোর্স-স্তরের কুইজ';

  @override
  String get adminQuizTimeLimit => 'সময়সীমা (সেকেন্ড, ০ = নেই)';

  @override
  String get adminQuizPassingScore => 'পাস স্কোর (প্রয়োজনীয় সঠিক উত্তর)';

  @override
  String get adminQuizQuestionsSection => 'প্রশ্ন';

  @override
  String get adminQuizQuestionsEmpty =>
      'এখনো কোনো প্রশ্ন নেই। সংরক্ষণের আগে অন্তত একটি যোগ করুন।';

  @override
  String get adminQuizEmptyList => 'এখনো কোনো কুইজ নেই।';

  @override
  String get adminQuizQuestionsRequired => 'অন্তত একটি প্রশ্ন যোগ করুন।';

  @override
  String get adminQuizPassingScoreTooHigh =>
      'পাস স্কোর প্রশ্ন সংখ্যার বেশি হতে পারে না।';

  @override
  String get adminQuizAddQuestion => 'প্রশ্ন যোগ';

  @override
  String get adminQuizQuestionCreateTitle => 'প্রশ্ন যোগ';

  @override
  String get adminQuizQuestionEditTitle => 'প্রশ্ন সম্পাদনা';

  @override
  String get adminQuizQuestionDeleteTitle => 'প্রশ্ন মুছবেন?';

  @override
  String get adminQuizQuestionTextSection => 'প্রশ্ন';

  @override
  String get adminQuizQuestionText => 'প্রশ্নের টেক্সট';

  @override
  String get adminQuizQuestionTextRequired => 'প্রশ্নের টেক্সট প্রয়োজন।';

  @override
  String get adminQuizOptionsSection => 'উত্তরের অপশন';

  @override
  String get adminQuizSelectCorrectHint =>
      'সঠিক উত্তরের জন্য রেডিও বাটন নির্বাচন করুন।';

  @override
  String adminQuizOptionLabel(int number) {
    return 'অপশন $number';
  }

  @override
  String get adminQuizOptionRequired => 'অপশন প্রয়োজন।';

  @override
  String get adminQuizOptionsMinRequired => 'অন্তত দুটি অপশন প্রয়োজন।';

  @override
  String get adminQuizCorrectAnswerRequired =>
      'টেক্সট সহ একটি সঠিক উত্তর নির্বাচন করুন।';

  @override
  String get adminQuizExplanationSection => 'ব্যাখ্যা';

  @override
  String get adminQuizExplanation => 'ব্যাখ্যা (কুইজের পর দেখানো হবে)';

  @override
  String get adminQuizQuestionDone => 'সম্পন্ন';

  @override
  String adminQuizCorrectAnswer(String answer) {
    return 'উত্তর: $answer';
  }

  @override
  String adminQuizOptionCount(int count) {
    return '$count অপশন';
  }

  @override
  String get syllabusTitle => 'পাঠ্যক্রম';

  @override
  String get syllabusSearchHint => 'কোর্স খুঁজুন…';

  @override
  String get syllabusEmptyList => 'এখনো কোনো প্রকাশিত কোর্স নেই।';

  @override
  String get syllabusLoadFailed => 'কোর্স লোড করা যায়নি।';

  @override
  String get syllabusNoSearchResults =>
      'আপনার অনুসন্ধানের সাথে কোনো কোর্স মিলেনি।';

  @override
  String get syllabusAllTags => 'সব';

  @override
  String get syllabusEnroll => 'ভর্তি হন';

  @override
  String get syllabusEnrolled => 'ভর্তি হয়েছেন';

  @override
  String get syllabusEnrollPrompt =>
      'এই কোর্সে আপনার অগ্রগতি ট্র্যাক করতে ভর্তি হন।';

  @override
  String get syllabusEnrollSuccess => 'আপনি ভর্তি হয়েছেন!';

  @override
  String syllabusProgressLabel(int completed, int total) {
    return '$total পাঠের মধ্যে $completed';
  }

  @override
  String get syllabusCourseCompleted => 'কোর্স সম্পন্ন';

  @override
  String get syllabusLessonsSection => 'পাঠ';

  @override
  String get syllabusNoLessons => 'এখনো কোনো পাঠ প্রকাশিত হয়নি।';

  @override
  String syllabusLessonCount(int count) {
    return '$countটি পাঠ';
  }

  @override
  String get syllabusCourseLoadFailed => 'কোর্স লোড করা যায়নি।';

  @override
  String get syllabusLessonLoadFailed => 'পাঠ লোড করা যায়নি।';

  @override
  String get syllabusMarkComplete => 'সম্পন্ন হিসেবে চিহ্নিত করুন';

  @override
  String get syllabusLessonCompleted => 'পাঠ সম্পন্ন';

  @override
  String get syllabusLessonCompleteSuccess => 'অগ্রগতি সংরক্ষিত!';

  @override
  String get syllabusEnrollToComplete =>
      'পাঠের অগ্রগতি ট্র্যাক করতে এই কোর্সে ভর্তি হন।';

  @override
  String get syllabusOpenPdf => 'PDF খুলুন';

  @override
  String get syllabusOpenLink => 'লিংক খুলুন';

  @override
  String get syllabusInvalidYoutubeUrl => 'এই পাঠের YouTube URL সঠিক নয়।';

  @override
  String get syllabusVideoNowPlaying => 'এখন চলছে';

  @override
  String get syllabusVideoRewind => '১০ সেকেন্ড পেছনে';

  @override
  String get syllabusVideoForward => '১০ সেকেন্ড এগিয়ে';

  @override
  String get syllabusVideoRestart => 'আবার শুরু';

  @override
  String get syllabusVideoMute => 'নিঃশব্দ';

  @override
  String get syllabusVideoUnmute => 'শব্দ চালু';

  @override
  String get syllabusVideoOpenYoutube => 'YouTube-এ খুলুন';

  @override
  String get syllabusLaunchUrlFailed => 'এই রিসোর্স খোলা যায়নি।';

  @override
  String get syllabusQuizTitle => 'কুইজ';

  @override
  String get syllabusQuizLoadFailed => 'এই কুইজ লোড করা যায়নি।';

  @override
  String get syllabusQuizRulesTitle => 'শুরু করার আগে';

  @override
  String syllabusQuizQuestionCount(int count) {
    return '$countটি প্রশ্ন';
  }

  @override
  String syllabusQuizTimeLimitLabel(String limit) {
    return 'সময়সীমা: $limit';
  }

  @override
  String get syllabusQuizNoTimeLimit => 'সময়সীমা নেই';

  @override
  String syllabusQuizPassingScoreLabel(int score) {
    return '$scoreটি সঠিক উত্তরে পাস';
  }

  @override
  String get syllabusQuizPreviousAttempts => 'আপনার চেষ্টা';

  @override
  String syllabusQuizAttemptCount(int count) {
    return '$countটি চেষ্টা';
  }

  @override
  String syllabusQuizAttemptNumber(int number) {
    return 'চেষ্টা #$number';
  }

  @override
  String syllabusQuizAttemptsLabel(int count, int score, int total) {
    return '$countটি চেষ্টা · সেরা $score/$total';
  }

  @override
  String syllabusQuizAttemptHistoryRow(int score, int total, String date) {
    return '$score/$total · $date';
  }

  @override
  String get syllabusQuizAttemptPassed => 'পাস';

  @override
  String get syllabusQuizAttemptFailed => 'অসফল';

  @override
  String syllabusQuizBestScore(int score, int total) {
    return 'সর্বোচ্চ স্কোর: $score / $total';
  }

  @override
  String get syllabusQuizAlreadyPassed => 'আপনি এই কুইজে পাস করেছেন';

  @override
  String get syllabusQuizStart => 'কুইজ শুরু করুন';

  @override
  String syllabusQuizProgress(int current, int total) {
    return 'প্রশ্ন $current / $total';
  }

  @override
  String get syllabusQuizQuestionLabel => 'প্রশ্ন';

  @override
  String get syllabusQuizNext => 'পরবর্তী';

  @override
  String get syllabusQuizPrevious => 'পূর্ববর্তী';

  @override
  String get syllabusQuizSubmit => 'জমা দিন';

  @override
  String get syllabusQuizTimeRemaining => 'বাকি সময়';

  @override
  String get syllabusQuizTimeUp => 'সময় শেষ — আপনার উত্তর জমা দেওয়া হচ্ছে।';

  @override
  String get syllabusQuizConfirmExitTitle => 'কুইজ ছেড়ে যাবেন?';

  @override
  String get syllabusQuizConfirmExitMessage =>
      'এই চেষ্টার অগ্রগতি হারিয়ে যাবে।';

  @override
  String get syllabusQuizLeave => 'ছেড়ে যান';

  @override
  String get syllabusQuizResultTitle => 'কুইজ ফলাফল';

  @override
  String get syllabusQuizResultPassed => 'পাস!';

  @override
  String get syllabusQuizResultFailed => 'পাস হয়নি';

  @override
  String syllabusQuizYourScore(int score, int total) {
    return 'স্কোর: $score / $total';
  }

  @override
  String syllabusQuizTimeTaken(String time) {
    return 'সময় লেগেছে: $time';
  }

  @override
  String get syllabusQuizReviewSection => 'উত্তর পর্যালোচনা';

  @override
  String syllabusQuizReviewQuestion(int number) {
    return 'প্রশ্ন $number';
  }

  @override
  String get syllabusQuizYourAnswer => 'আপনার উত্তর';

  @override
  String get syllabusQuizCorrectAnswer => 'সঠিক উত্তর';

  @override
  String get syllabusQuizExplanation => 'ব্যাখ্যা';

  @override
  String get syllabusQuizRetry => 'আবার চেষ্টা করুন';

  @override
  String get syllabusQuizBackToCourse => 'কোর্সে ফিরে যান';

  @override
  String get syllabusQuizExcellent => 'অসাধারণ!';

  @override
  String get syllabusQuizGoodEffort => 'ভালো চেষ্টা!';

  @override
  String get syllabusQuizKeepLearning => 'শেখা চালিয়ে যান!';

  @override
  String get syllabusQuizNotReady => 'এই কুইজ এখনো প্রস্তুত নয়।';

  @override
  String get syllabusQuizBismillahTitle => 'বিসমিল্লাহ দিয়ে শুরু করুন';

  @override
  String get syllabusQuizBismillahArabic =>
      'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ';

  @override
  String get syllabusQuizBismillahTranslation =>
      'পরম করুণাময় ও অসীম দয়ালু আল্লাহর নামে।';

  @override
  String get syllabusQuizBismillahIntention =>
      'হে আল্লাহ, আমাকে উপকারী জ্ঞান ও সঠিক বোঝাপড়া দান করুন।';

  @override
  String get syllabusQuizBismillahBegin => 'কুইজ শুরু করুন';

  @override
  String get lmsXpSectionTitle => 'শিক্ষার অগ্রগতি';

  @override
  String lmsXpLabel(int xp) {
    return '$xp XP';
  }

  @override
  String lmsXpToNextLevel(int xp) {
    return 'পরবর্তী স্তরে $xp XP';
  }

  @override
  String get lmsLevelUpTitle => 'নতুন স্তর!';

  @override
  String get lmsLevelUpTapToContinue => 'চালিয়ে যেতে ট্যাপ করুন';

  @override
  String get lessonDiscussionTitle => 'আলোচনা';

  @override
  String get lessonDiscussionEmpty =>
      'এখনো কোনো মন্তব্য নেই। আপনার পড়াশোনার দলের সাথে কথোপকথন শুরু করুন।';

  @override
  String get lessonDiscussionHint => 'এই পাঠ সম্পর্কে আপনার মতামত শেয়ার করুন…';

  @override
  String get lessonDiscussionPost => 'পোস্ট';

  @override
  String get lessonDiscussionPostFailed =>
      'মন্তব্য পোস্ট করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get lessonDiscussionLoadFailed => 'আলোচনা লোড করা যায়নি।';

  @override
  String get lessonDiscussionEnrollPrompt =>
      'আলোচনায় যোগ দিতে এই কোর্সে এনরোল করুন।';

  @override
  String get lessonDiscussionEditTitle => 'মন্তব্য সম্পাদনা';

  @override
  String get lessonDiscussionEditFailed =>
      'মন্তব্য সংরক্ষণ করা যায়নি। আবার চেষ্টা করুন।';

  @override
  String get lessonDiscussionEdited => 'সম্পাদিত';

  @override
  String get courseCertificateTitle => 'সমাপনী সনদ';

  @override
  String get courseCertificateArabic => 'بارك الله فيك';

  @override
  String get courseCertificatePresentedTo => 'সম্মানিত';

  @override
  String get courseCertificateForCourse => 'কোর্স সম্পন্নের জন্য';

  @override
  String courseCertificateDate(String date) {
    return 'সম্পন্ন: $date';
  }

  @override
  String get courseCertificateShare => 'শেয়ার';

  @override
  String get courseCertificateView => 'সনদ দেখুন';

  @override
  String get syllabusBookmarkedFilter => 'বুকমার্ক';

  @override
  String get syllabusBookmarksEmpty => 'এখনো কোনো বুকমার্ক নেই।';

  @override
  String get syllabusAudioLoadFailed => 'অডিও লেসন লোড করা যায়নি।';

  @override
  String get quranTitle => 'কুরআন';

  @override
  String get quranSurahList => 'সূরাসমূহ';

  @override
  String get quranReader => 'মুসহাফ পাঠ';

  @override
  String get quranMeccan => 'মাক্কী';

  @override
  String get quranMedinan => 'মাদানী';

  @override
  String quranAyahs(int count) {
    return '$count আয়াত';
  }

  @override
  String quranPage(int page) {
    return 'পৃষ্ঠা $page';
  }

  @override
  String quranJuz(int juz) {
    return 'পারা $juz';
  }

  @override
  String get quranTranslation => 'অনুবাদ';

  @override
  String get quranSelectTranslator => 'অনুবাদক নির্বাচন';

  @override
  String get quranSelectQari => 'ক্বারী নির্বাচন';

  @override
  String get quranTranslatorKhan => 'মুহিউদ্দীন খান';

  @override
  String get quranTranslatorSahih => 'সহীহ ইন্টারন্যাশনাল';

  @override
  String get quranSearchHint => 'সূরা খুঁজুন...';

  @override
  String quranContinueReading(int page) {
    return 'পৃষ্ঠা $page থেকে চালিয়ে যান';
  }

  @override
  String get quranOpenReader => 'খুলুন';

  @override
  String get quranFontSize => 'আরবি টেক্সট সাইজ';

  @override
  String get quranNoTranslation => 'অনুবাদ লুকানো বা উপলব্ধ নয়';

  @override
  String quranAyahLabel(int ayah) {
    return 'আয়াত $ayah';
  }

  @override
  String get quranJumpToPage => 'পৃষ্ঠায় যান';

  @override
  String get quranJumpToSurah => 'সূরায় যান';

  @override
  String get quranMushafMode => 'মুসহাফ দেখুন';

  @override
  String get quranSurahMode => 'সূরার তালিকা';

  @override
  String quranPageOf(int page, int total) {
    return 'পৃষ্ঠা $page / $total';
  }

  @override
  String get quranTranslationFontSize => 'অনুবাদ টেক্সট সাইজ';

  @override
  String get quranPageTheme => 'পৃষ্ঠার থিম';

  @override
  String get quranJumpToAyah => 'আয়াতে যান';

  @override
  String get quranJumpToAyahHint => 'আয়াত নম্বর লিখুন';

  @override
  String get quranAyahCopied => 'আয়াত ক্লিপবোর্ডে কপি হয়েছে';

  @override
  String get qiblaTitle => 'কিবলা';

  @override
  String get qiblaGrantLocationPermission => 'লোকেশন পারমিশন দিন';

  @override
  String get qiblaOpenSettings => 'সেটিংস খুলুন';

  @override
  String get qiblaNorth => 'উ';

  @override
  String get qiblaEast => 'পূ';

  @override
  String get qiblaSouth => 'দ';

  @override
  String get qiblaWest => 'প';

  @override
  String get termsAndConditions => 'শর্তাবলী';

  @override
  String get privacyPolicy => 'প্রাইভেসি পলিসি';

  @override
  String get historyLight => 'হালকা';

  @override
  String get historyMinimal => 'সামান্য';

  @override
  String historyMotivationFull(int days) {
    return 'মাশাআল্লাহ! আপনি এই মাসে $days দিন পূর্ণ আমল করেছেন। আল্লাহ কবুল করুন।';
  }

  @override
  String get historyMotivationPartial =>
      'আপনি নিয়মিত চেষ্টা করছেন — এটাই সবচেয়ে গুরুত্বপূর্ণ। ধীরে ধীরে আরও বাড়বে ইনশাআল্লাহ।';

  @override
  String get historyMotivationMinimal =>
      'প্রতিটি ছোট আমলও আল্লাহর কাছে মূল্যবান। আজকে একটু বেশি করার চেষ্টা করুন।';

  @override
  String get historyMotivationNoData =>
      'কিছু দিন লগ করা হয়নি — কোনো সমস্যা নেই। আজ থেকে আবার শুরু করুন, আল্লাহ ক্ষমাশীল।';

  @override
  String get historyMotivationDefault =>
      'প্রতিদিন আমল লগ করুন — ছোট হলেও নিয়মিত আমলই সর্বোত্তম।';

  @override
  String appVersion(String version) {
    return 'ভার্সন $version';
  }

  @override
  String get streakSheetLast7Days => 'গত ৭ দিন';

  @override
  String get streakSheetPrevious => 'আগের';

  @override
  String get streakSheetNext => 'পরবর্তী';

  @override
  String get streakSheetCompleted => 'সম্পন্ন';

  @override
  String get streakSheetMissed => 'মিসড';

  @override
  String get streakSheetToday => 'আজ';

  @override
  String get streakSheetPending => 'অপেক্ষমান';

  @override
  String get streakSheetPreAccount => 'অ্যাকাউন্টের আগে';

  @override
  String get streakSheetNoLog => 'এই দিনের জন্য কোনো লগ সাবমিট হয়নি';

  @override
  String get streakSheetNotYetSubmitted => 'আজ এখনো লগ সাবমিট হয়নি';

  @override
  String get streakSheetFreezeAvailable => 'ফ্রিজ উপলব্ধ';

  @override
  String get streakSheetFreezeUsed => 'এই সপ্তাহে ফ্রিজ ব্যবহৃত';

  @override
  String get streakSheetScore => 'স্কোর';

  @override
  String get streakSheetBestStreak => 'সেরা';

  @override
  String get myReports => 'আমার রিপোর্ট';

  @override
  String get reportsWeeklyTab => 'সাপ্তাহিক';

  @override
  String get reportsMonthlyTab => 'মাসিক';

  @override
  String get reportsCustomTab => 'কাস্টম';

  @override
  String get reportsWeeklyTitle => 'সাপ্তাহিক রিপোর্ট';

  @override
  String get reportsMonthlyTitle => 'মাসিক রিপোর্ট';

  @override
  String get reportsCustomTitle => 'কাস্টম রিপোর্ট';

  @override
  String get reportsAvgScore => 'গড় স্কোর / ১০০';

  @override
  String reportsDaysLogged(Object logged, Object total) {
    return '$logged/$total দিন লগ হয়েছে';
  }

  @override
  String get reportsCurrentStreak => 'বর্তমান স্ট্রিক';

  @override
  String get reportsBestStreak => 'সেরা স্ট্রিক';

  @override
  String get reportsConsistency => 'ধারাবাহিকতা';

  @override
  String get reportsBestDayScore => 'সেরা দিনের স্কোর';

  @override
  String get reportsCommunityRank => 'কমিউনিটি র‍্যাঙ্ক';

  @override
  String get reportsRankUnavailable => 'শুধু বর্তমান সময়কালে';

  @override
  String get reportsDaysInRange => 'রেঞ্জের দিন';

  @override
  String get reportsDaysLoggedLabel => 'লগ করা দিন';

  @override
  String get reportsChartDaily => 'দৈনিক স্কোর';

  @override
  String get reportsChartWeekly => 'সাপ্তাহিক গড় স্কোর';

  @override
  String get reportsAmalBreakdown => 'আমলের পারফরম্যান্স';

  @override
  String get prayerBreakdown => 'নামাজের ধারাবাহিকতা';

  @override
  String get prayerHabits => 'নামাজের অভ্যাস';

  @override
  String get prayerStats => 'নামাজের পরিসংখ্যান';

  @override
  String get noBreakdownAvailable => 'বিস্তারিত তথ্য নেই';

  @override
  String get reportsInsights => 'সারসংক্ষেপ';

  @override
  String reportsBestDayInsight(Object day, Object score) {
    return 'সেরা দিন ছিল $day, স্কোর $score/১০০';
  }

  @override
  String reportsWeakestAmalInsight(Object label, Object done, Object total) {
    return 'দুর্বলতম আমল: $label — $total দিনের মধ্যে $done দিন সম্পন্ন';
  }

  @override
  String reportsStrongestAmalInsight(Object label, Object done, Object total) {
    return 'সবচেয়ে শক্তিশালী আমল: $label — $total দিনের মধ্যে $done দিন সম্পন্ন';
  }

  @override
  String reportsTrendUp(Object points) {
    return 'আগের সময়কালের তুলনায় স্কোর +$points পয়েন্ট বেড়েছে';
  }

  @override
  String reportsTrendDown(Object points) {
    return 'আগের সময়কালের তুলনায় স্কোর $points পয়েন্ট কমেছে';
  }

  @override
  String get reportsTrendFlat => 'আগের সময়কালের তুলনায় স্কোর অপরিবর্তিত';

  @override
  String reportsRankInsight(Object rank) {
    return 'এই সময়কালে কমিউনিটিতে আপনার র‍্যাঙ্ক #$rank';
  }

  @override
  String get reportsHadithOfPeriod => 'সময়কালের হাদিস';

  @override
  String get reportsShare => 'শেয়ার';

  @override
  String get reportsSharing => 'প্রস্তুত হচ্ছে…';

  @override
  String get reportsLoadFailed => 'এখন রিপোর্ট লোড করা যায়নি।';

  @override
  String get reportsShareFailed => 'এখন রিপোর্ট শেয়ার করা যায়নি।';

  @override
  String get reportsRetry => 'আবার চেষ্টা';

  @override
  String get reportsEmptyPeriod =>
      'এই সময়কালে এখনো কোনো আমল লগ নেই। রিপোর্ট দেখতে লগ করা শুরু করুন।';

  @override
  String get reportsThisWeek => 'এই সপ্তাহ';

  @override
  String get reportsThisMonth => 'এই মাস';

  @override
  String get reportsCustomRange => 'কাস্টম রেঞ্জ';

  @override
  String get reportsPickRange => 'তারিখ রেঞ্জ বেছে নিন';

  @override
  String get reportsSelectStart => 'শুরুর তারিখ নির্বাচন করুন';

  @override
  String get reportsSelectEnd => 'শেষ তারিখ নির্বাচন করুন';

  @override
  String get reportsApplyRange => 'প্রয়োগ';

  @override
  String get reportsCustomRangeTooLong => 'সর্বোচ্চ রেঞ্জ ৯০ দিন।';

  @override
  String get reportsInvalidRange =>
      'শেষ তারিখ শুরুর তারিখের পরে বা সমান হতে হবে।';

  @override
  String get reportsRangeHint =>
      'শুরুর তারিখ, তারপর শেষ তারিখ ট্যাপ করুন (সর্বোচ্চ ৯০ দিন)।';

  @override
  String get reportsEmDash => '—';

  @override
  String get updateModalTitle => 'নতুন আপডেট পাওয়া গেছে';

  @override
  String get updateModalMessage =>
      'আমল ট্র্যাকারের একটি নতুন সংস্করণ পাওয়া গেছে। সেরা অভিজ্ঞতার জন্য আপডেট করুন।';

  @override
  String get updateModalUpdateNow => 'এখনই আপডেট করুন';

  @override
  String get updateModalMaybeLater => 'পরে করব';

  @override
  String get adminAppConfigTitle => 'অ্যাপ কনফিগ';

  @override
  String get adminAppConfigUpdateSettings => 'আপডেট সেটিংস';

  @override
  String get adminAppConfigFlags => 'ফ্ল্যাগ';

  @override
  String get adminAppConfigActive => 'সক্রিয়';

  @override
  String get adminAppConfigActiveSubtitle => 'সংস্করণ পরীক্ষা সক্রিয় করুন';

  @override
  String get adminAppConfigForceUpdate => 'বাধ্যতামূলক আপডেট';

  @override
  String get adminAppConfigForceUpdateSubtitle =>
      'ব্যবহারকারী মোডাল বন্ধ করতে পারবে না';

  @override
  String get adminAppConfigSaved => 'অ্যাপ কনফিগ সংরক্ষিত হয়েছে।';

  @override
  String get adminAppConfigSaveFailed => 'অ্যাপ কনফিগ সংরক্ষণ করা যায়নি।';

  @override
  String get adminAppConfigLatestVersion => 'সর্বশেষ সংস্করণ (যেমন 1.1.0)';

  @override
  String get adminAppConfigLatestVersionCode => 'সর্বশেষ সংস্করণ কোড (যেমন 10)';

  @override
  String get adminAppConfigPlayStoreUrl => 'প্লে স্টোর URL';

  @override
  String get adminAppConfigUpdateTitle => 'আপডেট শিরোনাম';

  @override
  String get adminAppConfigUpdateMessage => 'আপডেট বার্তা';

  @override
  String get adminAppConfigMinVersionCode =>
      'ন্যূনতম সমর্থিত সংস্করণ কোড (0 = নিষ্ক্রিয়)';

  @override
  String get adminAppConfigButtonLabel => 'বাটন লেবেল (ঐচ্ছিক)';

  @override
  String get streakSheetFrozen => 'ফ্রিজ';

  @override
  String get streakFreezeTitle => 'স্ট্রিক ফ্রিজ';

  @override
  String streakFreezeDescription(Object days) {
    return 'আপনি গতকাল মিস করেছেন। আপনার স্ট্রিক বাঁচিয়ে রাখতে একটি স্ট্রিক ফ্রিজ ব্যবহার করুন — এটি $days দিনের স্ট্রিক হবে।';
  }

  @override
  String get streakFreezesLeftThisWeek => 'এই সপ্তাহে অবশিষ্ট ফ্রিজ';

  @override
  String get streakFreezeUseButton => 'হ্যাঁ, আমার ফ্রিজ ব্যবহার করুন';

  @override
  String get streakFreezeResetButton => 'না, আমার স্ট্রিক রিসেট করুন';

  @override
  String get reportsPrayerEmptyTitle => 'এখনো নামাযের তথ্য নেই';

  @override
  String get reportsPrayerEmptyMessage =>
      'নামাযের ধারাবাহিকতা দেখতে নামায লগ করা শুরু করুন।';

  @override
  String get tutorialPrayerTapHint =>
      'নামায চিহ্নিত করতে একটি বৃত্তে ট্যাপ করুন';

  @override
  String get tutorialGotIt => 'বুঝেছি';

  @override
  String get seeLess => 'কম দেখুন';

  @override
  String get rateApp => 'আমল ট্র্যাকার রেট করুন';

  @override
  String get rateAppSubtitle => 'অ্যাপটি ভালো লাগলে আমাদের জানান!';

  @override
  String get rateAppError => 'স্টোর লিস্টিং খোলা সম্ভব হয়নি।';

  @override
  String get sendFeedback => 'মতামত পাঠান';

  @override
  String get sendFeedbackSubtitle =>
      'ত্রুটি রিপোর্ট করুন বা নতুন ফিচারের অনুরোধ করুন';

  @override
  String get reportBug => 'ত্রুটি রিপোর্ট করুন';

  @override
  String get reportBugSubtitle => 'কোনো কিছু ঠিকমতো কাজ না করলে আমাদের জানান';

  @override
  String get requestFeature => 'নতুন ফিচারের অনুরোধ করুন';

  @override
  String get requestFeatureSubtitle => 'কোনো ধারণা আছে? আমরা শুনতে চাই!';

  @override
  String get adminFeedbacksTitle => 'ব্যবহারকারীর মতামত';

  @override
  String get submitFeedbackSuccess =>
      'মতামত সফলভাবে জমা দেওয়া হয়েছে। আপনাকে ধন্যবাদ!';

  @override
  String get feedbackContentHint => 'আপনার মতামত বিস্তারিত লিখুন...';

  @override
  String get personalizationSection => 'ব্যক্তিগতকরণ';

  @override
  String get settingsGender => 'লিঙ্গ';

  @override
  String get genderSelectionTitle => 'আপনার লিঙ্গ নির্বাচন করুন';

  @override
  String get genderSelectionSubtitle =>
      'আপনার নির্বাচন অনুযায়ী আমলের তালিকা সাজানো হবে। পরে সেটিংস থেকে পরিবর্তন করা যাবে।';

  @override
  String get genderMale => 'পুরুষ';

  @override
  String get genderFemale => 'মহিলা';

  @override
  String get genderConfirm => 'নিশ্চিত করুন';

  @override
  String get genderSkip => 'এড়িয়ে যান';

  @override
  String get specialTimeToggleTitle => 'বিশেষ ওজরের সময়';

  @override
  String get specialTimeToggleSubtitle => 'বিশেষ ওজরে কিছু আমল প্রযোজ্য নয়';

  @override
  String optionalAmalSection(int count) {
    return '$count ঐচ্ছিক আমল';
  }

  @override
  String get optionalAmalSectionTitle => 'ঐচ্ছিক আমল';

  @override
  String get optionalAmalSectionHint => 'জামাতে না গেলেও চলবে';

  @override
  String inactiveSpecialTimeSection(int count) {
    return '$count বিশেষ সময়ে নিষ্ক্রিয়';
  }

  @override
  String get inactiveSpecialTimeExcusedSection =>
      'বিশেষ ওজরের সময় নিচের নির্দিষ্ট আমলগুলো মাফ।';

  @override
  String get adminAmalFieldPersonalizationSection => 'ব্যক্তিগতকরণ';

  @override
  String get adminAmalFieldGenderVisibility => 'লিঙ্গ ভিত্তিক দৃশ্যমানতা';

  @override
  String get adminAmalFieldGenderVisibilityAll => 'সব';

  @override
  String get adminAmalFieldGenderVisibilityMaleOnly => 'শুধু পুরুষ';

  @override
  String get adminAmalFieldGenderVisibilityFemaleOnly => 'শুধুমহিলা';

  @override
  String get adminAmalFieldFemaleDeprioritized =>
      'মহিলা ব্যবহারকারীদের জন্য অগ্রাধিকার হ্রাস';

  @override
  String get adminAmalFieldFemaleDeprioritizedSubtitle =>
      'মহিলা ব্যবহারকারীদের স্কোর গণনায় এই আমলের পয়েন্ট কমবে';

  @override
  String get adminAmalFieldDisableDuringSpecialTime =>
      'বিশেষ ওজরের সময় বন্ধ রাখুন';

  @override
  String get adminAmalFieldDisableDuringSpecialTimeSubtitle =>
      'বিশেষ ওজরের সময়ে এই আমল ব্যবহারকারীদের কাছে দেখাবে না';

  @override
  String get reportsSpecialTimeLegend => 'বিশেষ ওজরের সময়ের দিন';

  @override
  String get reportsSpecialTimeLegendHint =>
      'ম্লান বারগুলো বিশেষ ওজরের সময়ে লগ করা হয়েছিল';

  @override
  String get battleTeaserTitle => 'শীঘ্রই আসছে: ফ্রেন্ডদের চ্যালেঞ্জ করুন 🏆';

  @override
  String get battleTeaserSubtitle =>
      'কুরআন, হাদিস, সীরাহ ও আরও অনেক বিষয়ে কুইজ ব্যাটেল — মজার, দ্রুত, আর একসাথে শেখার দারুণ একটা উপায়।';

  @override
  String get battleTeaserYes => 'দারুণ হবে!';

  @override
  String get battleTeaserNo => 'ভালো হবে না';

  @override
  String get adminKnowledgeBattleTitle => 'নলেজ ব্যাটেল স্ট্যাটস';

  @override
  String get adminKnowledgeBattleSeen => 'দেখেছেন';

  @override
  String get adminKnowledgeBattleInterested => 'আগ্রহী';

  @override
  String get adminKnowledgeBattleNotInterested => 'আগ্রহী নয়';

  @override
  String get adminKnowledgeBattleDismissed => 'কেটে দিয়েছেন';

  @override
  String get adminKnowledgeBattleInterestRate => 'আগ্রহের হার';

  @override
  String get adminKnowledgeBattleDailyPlayers => 'আজকের ইউনিক খেলোয়াড়';

  @override
  String get adminKnowledgeBattleTotalToday => 'আজকের মোট ব্যাটেল';

  @override
  String get source => 'সূত্র';

  @override
  String get reportQuestion => 'প্রশ্ন রিপোর্ট করুন';

  @override
  String get selectReason => 'কারণ নির্বাচন করুন';

  @override
  String get reportDetails => 'অতিরিক্ত তথ্য (ঐচ্ছিক)';

  @override
  String get submitReport => 'রিপোর্ট জমা দিন';

  @override
  String get adminQuestionReportsTitle => 'প্রশ্নের রিপোর্ট';

  @override
  String get battleNext => 'পরের প্রশ্ন';

  @override
  String get battlePrevious => 'আগের প্রশ্ন';

  @override
  String get battleFinish => 'শেষ করুন';

  @override
  String battleUnansweredWarning(int count) {
    return 'আপনার $count টি প্রশ্নের উত্তর দেওয়া বাকি আছে। আপনি কি শেষ করতে চান?';
  }

  @override
  String get battleStay => 'থাকুন';

  @override
  String get battleSubmit => 'সাবমিট করুন';

  @override
  String get battleTopic => 'বিষয়';

  @override
  String get battleQuestions => 'প্রশ্ন';

  @override
  String get battleTimeLimit => 'সময়';

  @override
  String get personalAmolSectionTitle => 'আমার আমল';

  @override
  String get personalAmolEmptyHeadline => 'আপনার প্রথম আমল যোগ করুন';

  @override
  String get personalAmolEmptySubtitle =>
      'যেকোনো দৈনন্দিন অভ্যাস, শুধু আপনার জন্য';

  @override
  String get personalAmolInfoTitle => 'আমার আমল কীভাবে কাজ করে';

  @override
  String get personalAmolInfoMenu => 'কীভাবে কাজ করে';

  @override
  String get personalAmolInfoBody1 =>
      'নিজের ইচ্ছামতো দৈনন্দিন আমল যোগ করুন — নামাজ, কুরআন তেলাওয়াত, সদকা, যা খুশি। এটা শুধু আপনিই দেখতে পারবেন।';

  @override
  String get personalAmolInfoBody2 =>
      'এটা কমিউনিটি স্কোর বা লিডারবোর্ডে যোগ হয় না। আপনার স্ট্রিক পুরোপুরি আপনার নিজের।';

  @override
  String get personalAmolInfoBody3 =>
      'সুইচ অন করে সম্পন্ন করুন, অথবা দৈনিক লক্ষ্য ঠিক করে + / − দিয়ে গণনা করুন। শেষে সেভ করুন।';

  @override
  String get personalAmolInfoBody4 =>
      'সর্বোচ্চ ১০টি আমল যোগ করা যাবে। কোনো আমল ডিলিট করলেও আগের দিনের হিস্টোরি থেকেই যাবে।';

  @override
  String get personalAmolInfoBody5 =>
      'অগ্রগতি দেখতে মাই রিপোর্ট বা মাই প্রোফাইলে যান।';

  @override
  String get personalAmolInfoGotIt => 'বুঝেছি';

  @override
  String get personalAmolNoneDueToday => 'আজ কোনো আমল নেই';

  @override
  String get personalAmolEmptyCta => 'যোগ করুন';

  @override
  String personalAmolCapMessage(Object max) {
    return 'আপনি $maxটি আমলের সীমায় পৌঁছে গেছেন';
  }

  @override
  String get personalAmolListTitle => 'আমার আমল';

  @override
  String get personalAmolCreateTitle => 'নতুন আমল';

  @override
  String get personalAmolEditTitle => 'আমল এডিট করুন';

  @override
  String get personalAmolNameLabel => 'নাম';

  @override
  String get personalAmolNameHint => 'যেমনঃ কুরআন পড়া, সদকা দেওয়া';

  @override
  String get personalAmolNameRequired => 'একটি নাম দিন';

  @override
  String get personalAmolIconLabel => 'আইকন';

  @override
  String get personalAmolFrequencyLabel => 'কবে করবেন';

  @override
  String get personalAmolFrequencyDaily => 'প্রতিদিন';

  @override
  String get personalAmolFrequencyWeekdays => 'নির্দিষ্ট দিনে';

  @override
  String get personalAmolAddLabel => 'যোগ করুন';

  @override
  String get personalAmolSaveLabel => 'সেভ করুন';

  @override
  String get personalAmolEditLabel => 'এডিট করুন';

  @override
  String get personalAmolDeleteLabel => 'ডিলিট করুন';

  @override
  String get personalAmolDeleteConfirm => 'এই আমলটি ডিলিট করবেন?';

  @override
  String get personalAmolDeleteSubtitle =>
      'শুধু আমলটি ডিলিট হবে, আপনার হিস্টোরি থাকবে';

  @override
  String personalAmolStreakLabel(Object n) {
    return '$n দিনের স্ট্রিক';
  }

  @override
  String personalAmolProgressLabel(Object done, Object total) {
    return '$done/$total সম্পন্ন';
  }

  @override
  String get personalAmolHistorySection => 'আমার আমল';

  @override
  String get personalAmolDeletedHistorySection => 'সম্পন্ন (ডিলিট করা)';

  @override
  String get personalAmolHistoryCompleted => 'সম্পন্ন হয়েছে';

  @override
  String get personalAmolHistoryNotCompleted => 'সম্পন্ন হয়নি';

  @override
  String get personalAmolHistoryTotalLabel => 'মোট যতবার সম্পন্ন হয়েছে';

  @override
  String get personalAmolTypeLabel => 'ট্র্যাকিংয়ের ধরন';

  @override
  String get personalAmolTypeToggle => 'হ্যাঁ / না';

  @override
  String get personalAmolTypeCount => 'গণনা';

  @override
  String get personalAmolTargetLabel => 'দৈনিক লক্ষ্য';

  @override
  String get personalAmolTargetHint => 'দিনে কতবার';

  @override
  String get personalAmolSeeAllIcons => 'সব দেখুন';

  @override
  String get personalAmolIconPickerTitle => 'আইকন বাছাই করুন';

  @override
  String get personalAmolWeekdaySat => 'শনি';

  @override
  String get personalAmolWeekdaySun => 'রবি';

  @override
  String get personalAmolWeekdayMon => 'সোম';

  @override
  String get personalAmolWeekdayTue => 'মঙ্গল';

  @override
  String get personalAmolWeekdayWed => 'বুধ';

  @override
  String get personalAmolWeekdayThu => 'বৃহস্পতি';

  @override
  String get personalAmolWeekdayFri => 'শুক্র';

  @override
  String get personalAmolCountMaxReached => 'লক্ষ্য পূরণ হয়ে গেছে!';

  @override
  String get personalAmolCountMinReached => 'গণনা এখন ০, আর কমানো যাবে না';

  @override
  String get personalAmolManage => 'ম্যানেজ';

  @override
  String get personalAmolEmptyProfile => 'এখনো কোনো ব্যক্তিগত আমল নেই';

  @override
  String get personalAmolLoadFailed => 'এখন ব্যক্তিগত আমল লোড করা যায়নি।';

  @override
  String get personalAmolSaved => 'ব্যক্তিগত আমল সংরক্ষণ করা হয়েছে ✓';

  @override
  String get personalAmolEditToday => 'আজকের ব্যক্তিগত আমল এডিট করুন';

  @override
  String get personalAmolReminderLabel => 'দৈনিক রিমাইন্ডার';

  @override
  String get personalAmolReminderOff => 'সেট করুন';

  @override
  String personalAmolReminderTitle(String amolName) {
    return '$amolName আমল-এর কথা মনে করিয়ে দিলাম';
  }

  @override
  String get personalAmolReminderBody => 'সময় হলে করে নেবেন, তাড়া নেই।';

  @override
  String personalAmolReminderTitleStreak(int days) {
    return '$days দিন ধরে চালিয়ে যাচ্ছেন — আজও রাখুন';
  }

  @override
  String personalAmolReminderBodyStreak(String amolName) {
    return '$amolName শেষ করে আজকের দিনটাও সুন্দর করে রাখুন।';
  }

  @override
  String personalAmolReminderTitleCount(String amolName, int done, int target) {
    return '$amolName — $done/$target হয়েছে';
  }

  @override
  String get personalAmolReminderBodyCount => 'বাকিটাও আজকের মধ্যে শেষ করুন।';

  @override
  String get reportsPersonalAmolBreakdown => 'ব্যক্তিগত আমল বিশ্লেষণ';

  @override
  String get closeLabel => 'বন্ধ করুন';

  @override
  String get statsLast30Days => 'গত ৩০ দিন';

  @override
  String get avg30Day => '৩০ দিনের গড়';

  @override
  String prayerBasedOnDays(String days) {
    return '$days দিনের ভিত্তিতে। লগ না করা দিন মিসড হিসেবে গণ্য হয়।';
  }

  @override
  String get prayerInfoTitle => 'এটি কীভাবে হিসাব করা হয়?';

  @override
  String get prayerInfoBody =>
      'প্রতিটি বৃত্ত দেখায়, এই সময়ে আপনি যতদিন লগ করতে পারতেন তার মধ্যে কতদিন ওই নামাজ আদায় করেছেন।\n\n• লগ না করা দিন মিসড হিসেবে গণ্য হয়।\n• যোগদানের আগের দিনগুলো গণ্য হয় না।\n• আজকের দিন সাবমিট করার পরেই গণ্য হয়।\n\nউদাহরণ: ৩০ দিনের মধ্যে ১ দিন লগ → প্রায় ৩%।';

  @override
  String get donateScreenTitle => 'দান করুন';

  @override
  String get donateImpactLine1 =>
      'আপনার দান আমল ট্র্যাকারকে সবার জন্য বিনামূল্যে রাখতে সাহায্য করে।';

  @override
  String get donateImpactLine2 => 'আল্লাহ আপনার সদকা কবুল করুন';

  @override
  String get donateHomeTitle => 'আমল ট্র্যাকারকে বিনামূল্যে রাখুন';

  @override
  String get donateHomeBody =>
      'একটুকু দানই এই আমল সঙ্গীকে উম্মাহর জন্য বিনামূল্যে রাখে।';

  @override
  String get donateHomeCta => 'দান করুন';

  @override
  String get donateSettingsHeader => 'সদকা';

  @override
  String get donateSettingsTitle => 'আমল ট্র্যাকারকে সাহায্য করুন';

  @override
  String get donateSettingsBody =>
      'এই বিনামূল্যে আমল সঙ্গীকে আরও মুসলিমের কাছে পৌঁছাতে সাহায্য করুন।';

  @override
  String get donateSettingsCta => 'দান করুন';

  @override
  String get donateMoreTitle => 'দান করুন';

  @override
  String get donateMoreSubtitle => 'আমল ট্র্যাকারের জন্য সদকা দিন';

  @override
  String get donateBkashTitle => 'বিকাশ';

  @override
  String get donateNagadTitle => 'নগদ';

  @override
  String get donateBkashInstructions =>
      'বিকাশ অ্যাপ খুলে \"সেন্ড মানি\" অপশন থেকে নিচের নম্বরে আপনার দান পাঠাতে পারবেন। আল্লাহ আপনার দান কবুল করুন।';

  @override
  String get donateNagadInstructions =>
      'নগদ অ্যাপ খুলে \"সেন্ড মানি\" অপশন থেকে নিচের নম্বরে আপনার দান পাঠাতে পারবেন। আল্লাহ আপনার দান কবুল করুন।';

  @override
  String get donateAccountLabel => 'অ্যাকাউন্ট নম্বর:';

  @override
  String get donateCopy => 'কপি করুন';

  @override
  String get donateCopied => 'নম্বর কপি হয়েছে';

  @override
  String get donateMayAllahAccept =>
      'আল্লাহ আপনার দান কবুল করুন এবং সওয়াব বহুগুণে বাড়িয়ে দিন।';
}
