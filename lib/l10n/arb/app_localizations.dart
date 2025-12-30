import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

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
/// import 'arb/app_localizations.dart';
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
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'QuitSmoking'**
  String get appTitle;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Goodbye smoke, hello health.'**
  String get splashTagline;

  /// No description provided for @updatePopupTitle.
  ///
  /// In en, this message translates to:
  /// **'New Update Available!'**
  String get updatePopupTitle;

  /// No description provided for @updatePopupIntro.
  ///
  /// In en, this message translates to:
  /// **'We\'ve just released a new version to support your quit-smoking journey:'**
  String get updatePopupIntro;

  /// No description provided for @updatePopupFeatures.
  ///
  /// In en, this message translates to:
  /// **'More detailed progress tracking\nDaily motivational reminders\nFaster and smoother performance'**
  String get updatePopupFeatures;

  /// No description provided for @updatePopupCallToAction.
  ///
  /// In en, this message translates to:
  /// **'Update now and make your smoke-free journey easier!'**
  String get updatePopupCallToAction;

  /// No description provided for @updateLater.
  ///
  /// In en, this message translates to:
  /// **'Update Later'**
  String get updateLater;

  /// No description provided for @updateNow.
  ///
  /// In en, this message translates to:
  /// **'Update Now'**
  String get updateNow;

  /// No description provided for @maintainPopupTitle.
  ///
  /// In en, this message translates to:
  /// **'Scheduled Maintenance'**
  String get maintainPopupTitle;

  /// No description provided for @maintainPopupIntro.
  ///
  /// In en, this message translates to:
  /// **'We\'re performing maintenance to improve your experience.'**
  String get maintainPopupIntro;

  /// No description provided for @maintainPopupMessage.
  ///
  /// In en, this message translates to:
  /// **'Please check back soon — your data and progress remain safe.'**
  String get maintainPopupMessage;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @languageInterfaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Language Interface'**
  String get languageInterfaceTitle;

  /// No description provided for @languageInterfaceDescription.
  ///
  /// In en, this message translates to:
  /// **'Select your language to track your journey and get motivation more easily.'**
  String get languageInterfaceDescription;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get selectDate;

  /// No description provided for @selectTime.
  ///
  /// In en, this message translates to:
  /// **'Select Time'**
  String get selectTime;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @whenDidYouQuitSmoking.
  ///
  /// In en, this message translates to:
  /// **'When did you quit smoking?'**
  String get whenDidYouQuitSmoking;

  /// No description provided for @quitDateDescription.
  ///
  /// In en, this message translates to:
  /// **'If you haven\'t quit yet, pick when you will do it'**
  String get quitDateDescription;

  /// No description provided for @at.
  ///
  /// In en, this message translates to:
  /// **'at'**
  String get at;

  /// No description provided for @cigarettesPerDayTitle.
  ///
  /// In en, this message translates to:
  /// **'How many cigarettes did you smoke per day?'**
  String get cigarettesPerDayTitle;

  /// No description provided for @cigarettesPerDayDescription.
  ///
  /// In en, this message translates to:
  /// **'Track your progress and see the benefits as you cut down.'**
  String get cigarettesPerDayDescription;

  /// No description provided for @cigarettesInPackTitle.
  ///
  /// In en, this message translates to:
  /// **'How many cigarettes were in the pack?'**
  String get cigarettesInPackTitle;

  /// No description provided for @cigarettesInPackDescription.
  ///
  /// In en, this message translates to:
  /// **'Helps us calculate your smoking habits and track your progress.'**
  String get cigarettesInPackDescription;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @changeTheCurrency.
  ///
  /// In en, this message translates to:
  /// **'Change the currency'**
  String get changeTheCurrency;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @packPriceTitle.
  ///
  /// In en, this message translates to:
  /// **'How much did a pack cost?'**
  String get packPriceTitle;

  /// No description provided for @packPriceDescription.
  ///
  /// In en, this message translates to:
  /// **'This helps us calculate how much money you\'ll save.'**
  String get packPriceDescription;

  /// No description provided for @enterPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter price'**
  String get enterPrice;

  /// No description provided for @celebrationTitle.
  ///
  /// In en, this message translates to:
  /// **'Celebrate your first smoke-free month'**
  String get celebrationTitle;

  /// No description provided for @celebrationDescription.
  ///
  /// In en, this message translates to:
  /// **'Pick your start date so we can track and celebrate this milestone together.'**
  String get celebrationDescription;

  /// No description provided for @cigarettesAvoided.
  ///
  /// In en, this message translates to:
  /// **'cigarettes avoided'**
  String get cigarettesAvoided;

  /// No description provided for @moneySaved.
  ///
  /// In en, this message translates to:
  /// **'money saved'**
  String get moneySaved;

  /// No description provided for @celebrationMessage.
  ///
  /// In en, this message translates to:
  /// **'According to the WHO, after quitting smoking for a while, your body will gradually transform and become healthier in four important aspects.'**
  String get celebrationMessage;

  /// No description provided for @loadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready for your \n smoke-free journey'**
  String get loadingTitle;

  /// No description provided for @minute.
  ///
  /// In en, this message translates to:
  /// **'minute'**
  String get minute;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get minutes;

  /// No description provided for @hour.
  ///
  /// In en, this message translates to:
  /// **'hour'**
  String get hour;

  /// No description provided for @hours.
  ///
  /// In en, this message translates to:
  /// **'hours'**
  String get hours;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'day'**
  String get day;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @week.
  ///
  /// In en, this message translates to:
  /// **'week'**
  String get week;

  /// No description provided for @weeks.
  ///
  /// In en, this message translates to:
  /// **'weeks'**
  String get weeks;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'month'**
  String get month;

  /// No description provided for @months.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get months;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'year'**
  String get year;

  /// No description provided for @years.
  ///
  /// In en, this message translates to:
  /// **'years'**
  String get years;

  /// No description provided for @perDay.
  ///
  /// In en, this message translates to:
  /// **'Per day'**
  String get perDay;

  /// No description provided for @perWeek.
  ///
  /// In en, this message translates to:
  /// **'Per week'**
  String get perWeek;

  /// No description provided for @perMonth.
  ///
  /// In en, this message translates to:
  /// **'Per month'**
  String get perMonth;

  /// No description provided for @perYear.
  ///
  /// In en, this message translates to:
  /// **'Per year'**
  String get perYear;

  /// No description provided for @overallProgress.
  ///
  /// In en, this message translates to:
  /// **'Overall Progress'**
  String get overallProgress;

  /// No description provided for @cigarettesAvoidedTitle.
  ///
  /// In en, this message translates to:
  /// **'Cigarettes Avoided'**
  String get cigarettesAvoidedTitle;

  /// No description provided for @moneySavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Money Saved'**
  String get moneySavedTitle;

  /// No description provided for @timeWonBack.
  ///
  /// In en, this message translates to:
  /// **'Time Won Back'**
  String get timeWonBack;

  /// No description provided for @healthImprovements.
  ///
  /// In en, this message translates to:
  /// **'Health Improvements'**
  String get healthImprovements;

  /// No description provided for @improvement1.
  ///
  /// In en, this message translates to:
  /// **'Your heart rate and blood pressure drop'**
  String get improvement1;

  /// No description provided for @improvement2.
  ///
  /// In en, this message translates to:
  /// **'The carbon monoxide level in your blood drops to normal'**
  String get improvement2;

  /// No description provided for @improvement3.
  ///
  /// In en, this message translates to:
  /// **'Your circulation improves and your lung function increases'**
  String get improvement3;

  /// No description provided for @improvement4.
  ///
  /// In en, this message translates to:
  /// **'Coughing and shortness of breath decrease'**
  String get improvement4;

  /// No description provided for @improvement5.
  ///
  /// In en, this message translates to:
  /// **'Your risk of coronary heart disease is about half that of a smoker\'s'**
  String get improvement5;

  /// No description provided for @improvement6.
  ///
  /// In en, this message translates to:
  /// **'The stroke risk is that of a nonsmoker\'s'**
  String get improvement6;

  /// No description provided for @improvement7.
  ///
  /// In en, this message translates to:
  /// **'Your risk of lung cancer falls to about half that of a smoker and your risk of cancer of the mouth, throat, esophagus, bladder, cervix, and pancreas decreases'**
  String get improvement7;

  /// No description provided for @improvement8.
  ///
  /// In en, this message translates to:
  /// **'The risk of coronary heart disease is that of a nonsmoker\'s'**
  String get improvement8;

  /// No description provided for @countdown.
  ///
  /// In en, this message translates to:
  /// **'Countdown'**
  String get countdown;

  /// No description provided for @countdownSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Now it\'s just a matter of time'**
  String get countdownSubtitle;

  /// No description provided for @daysLabel.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get daysLabel;

  /// No description provided for @hoursLabel.
  ///
  /// In en, this message translates to:
  /// **'Hours'**
  String get hoursLabel;

  /// No description provided for @minutesLabel.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get minutesLabel;

  /// No description provided for @secondsLabel.
  ///
  /// In en, this message translates to:
  /// **'Seconds'**
  String get secondsLabel;

  /// No description provided for @tab_home_title.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tab_home_title;

  /// No description provided for @tab_blogs_title.
  ///
  /// In en, this message translates to:
  /// **'Blogs'**
  String get tab_blogs_title;

  /// No description provided for @tab_achievements_title.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get tab_achievements_title;

  /// No description provided for @tab_shop_title.
  ///
  /// In en, this message translates to:
  /// **'Shop'**
  String get tab_shop_title;

  /// No description provided for @tab_profile_title.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get tab_profile_title;

  /// No description provided for @selected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selected;

  /// No description provided for @select_all.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get select_all;

  /// No description provided for @un_select_all.
  ///
  /// In en, this message translates to:
  /// **'Unselect all'**
  String get un_select_all;

  /// No description provided for @delete_all.
  ///
  /// In en, this message translates to:
  /// **'Delete all'**
  String get delete_all;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @are_you_sure_want_to_delete.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete?'**
  String get are_you_sure_want_to_delete;

  /// No description provided for @are_you_sure_want_to_delete_all.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete all?'**
  String get are_you_sure_want_to_delete_all;

  /// No description provided for @no_history.
  ///
  /// In en, this message translates to:
  /// **'You have no history'**
  String get no_history;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @delete_confirmation_message.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete {count} selected chat{plural}? This action cannot be undone.'**
  String delete_confirmation_message(Object count, Object plural);

  /// No description provided for @hello_im_here_for_you.
  ///
  /// In en, this message translates to:
  /// **'Hello! I’m here for you'**
  String get hello_im_here_for_you;

  /// No description provided for @ask_me_anything_or_just_say_hi.
  ///
  /// In en, this message translates to:
  /// **'Ask me anything or just say hi!'**
  String get ask_me_anything_or_just_say_hi;

  /// No description provided for @ai_assistant.
  ///
  /// In en, this message translates to:
  /// **'AI Assistant'**
  String get ai_assistant;

  /// No description provided for @copied_to_clipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get copied_to_clipboard;

  /// No description provided for @thank_you_for_your_feedback.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your feedback!'**
  String get thank_you_for_your_feedback;

  /// No description provided for @type_message.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get type_message;

  /// No description provided for @image.
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get image;

  /// No description provided for @youDidIt.
  ///
  /// In en, this message translates to:
  /// **'You did it!'**
  String get youDidIt;

  /// No description provided for @healthImproved.
  ///
  /// In en, this message translates to:
  /// **'Your health has improved'**
  String get healthImproved;

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get viewDetails;

  /// No description provided for @daysQuit.
  ///
  /// In en, this message translates to:
  /// **'Days quit'**
  String get daysQuit;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @cigarettesAvoidedLabel.
  ///
  /// In en, this message translates to:
  /// **'Cigarettes avoided'**
  String get cigarettesAvoidedLabel;

  /// No description provided for @timeBackLabel.
  ///
  /// In en, this message translates to:
  /// **'Time Back'**
  String get timeBackLabel;

  /// No description provided for @helloHealthChatbot.
  ///
  /// In en, this message translates to:
  /// **'Hello, I\'m your health chatbot!'**
  String get helloHealthChatbot;

  /// No description provided for @chatbotDescription.
  ///
  /// In en, this message translates to:
  /// **'Get the best quitting advice stay healthy together'**
  String get chatbotDescription;

  /// No description provided for @letsBegin.
  ///
  /// In en, this message translates to:
  /// **'Let\'s Begin!'**
  String get letsBegin;

  /// No description provided for @healthImprovementsLabel.
  ///
  /// In en, this message translates to:
  /// **'Health Improvements'**
  String get healthImprovementsLabel;

  /// No description provided for @improveHealthTitle.
  ///
  /// In en, this message translates to:
  /// **'Improve your health\nevery day'**
  String get improveHealthTitle;

  /// No description provided for @improveHealthDescription.
  ///
  /// In en, this message translates to:
  /// **'Track your progress and create good habits to live healthier every day.'**
  String get improveHealthDescription;

  /// No description provided for @myProcess.
  ///
  /// In en, this message translates to:
  /// **'My Process'**
  String get myProcess;

  /// No description provided for @communityLabel.
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get communityLabel;

  /// No description provided for @joinCommunity.
  ///
  /// In en, this message translates to:
  /// **'Join the smoke-free community'**
  String get joinCommunity;

  /// No description provided for @communityDescription.
  ///
  /// In en, this message translates to:
  /// **'Together, we stay strong and smoke-free'**
  String get communityDescription;

  /// No description provided for @chatNow.
  ///
  /// In en, this message translates to:
  /// **'Chat Now'**
  String get chatNow;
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
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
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
