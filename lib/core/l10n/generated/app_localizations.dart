import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('en'),
    Locale('hi'),
  ];

  /// Application title
  ///
  /// In en, this message translates to:
  /// **'My App'**
  String get appTitle;

  /// Shown when bootstrap completes successfully
  ///
  /// In en, this message translates to:
  /// **'Application ready'**
  String get bootstrapReady;

  /// Label for environment badge
  ///
  /// In en, this message translates to:
  /// **'Environment'**
  String get environmentLabel;

  /// Shown when database is initialized
  ///
  /// In en, this message translates to:
  /// **'Database ready'**
  String get databaseReady;

  /// Label for database schema version
  ///
  /// In en, this message translates to:
  /// **'Schema version'**
  String get schemaVersionLabel;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navItem1.
  ///
  /// In en, this message translates to:
  /// **'item1'**
  String get navItem1;

  /// No description provided for @navItem2.
  ///
  /// In en, this message translates to:
  /// **'item2'**
  String get navItem2;

  /// No description provided for @navItem3.
  ///
  /// In en, this message translates to:
  /// **'item3'**
  String get navItem3;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @designSystemTitle.
  ///
  /// In en, this message translates to:
  /// **'Design System'**
  String get designSystemTitle;

  /// No description provided for @sectionColors.
  ///
  /// In en, this message translates to:
  /// **'Colors'**
  String get sectionColors;

  /// No description provided for @sectionTypography.
  ///
  /// In en, this message translates to:
  /// **'Typography'**
  String get sectionTypography;

  /// No description provided for @sectionButtons.
  ///
  /// In en, this message translates to:
  /// **'Buttons'**
  String get sectionButtons;

  /// No description provided for @sectionInputs.
  ///
  /// In en, this message translates to:
  /// **'Inputs'**
  String get sectionInputs;

  /// No description provided for @sectionCards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get sectionCards;

  /// No description provided for @sectionNavigation.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get sectionNavigation;

  /// No description provided for @sectionOverlays.
  ///
  /// In en, this message translates to:
  /// **'Dialogs & Sheets'**
  String get sectionOverlays;

  /// No description provided for @sectionMisc.
  ///
  /// In en, this message translates to:
  /// **'Miscellaneous'**
  String get sectionMisc;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search items...'**
  String get searchHint;

  /// No description provided for @demoDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm action'**
  String get demoDialogTitle;

  /// No description provided for @demoDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'This is a themed confirmation dialog.'**
  String get demoDialogMessage;

  /// No description provided for @demoSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Action sheet'**
  String get demoSheetTitle;

  /// No description provided for @demoSheetBody.
  ///
  /// In en, this message translates to:
  /// **'This is a themed bottom sheet with a handle bar.'**
  String get demoSheetBody;

  /// No description provided for @demoEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No items yet'**
  String get demoEmptyTitle;

  /// No description provided for @demoEmptyDescription.
  ///
  /// In en, this message translates to:
  /// **'Add your first item to get started.'**
  String get demoEmptyDescription;

  /// No description provided for @demoAddItem.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get demoAddItem;

  /// No description provided for @toggleTheme.
  ///
  /// In en, this message translates to:
  /// **'Toggle theme'**
  String get toggleTheme;

  /// No description provided for @showDialog.
  ///
  /// In en, this message translates to:
  /// **'Show dialog'**
  String get showDialog;

  /// No description provided for @showSheet.
  ///
  /// In en, this message translates to:
  /// **'Show sheet'**
  String get showSheet;

  /// No description provided for @primary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get primary;

  /// No description provided for @secondary.
  ///
  /// In en, this message translates to:
  /// **'Secondary'**
  String get secondary;

  /// No description provided for @ghost.
  ///
  /// In en, this message translates to:
  /// **'Ghost'**
  String get ghost;

  /// No description provided for @danger.
  ///
  /// In en, this message translates to:
  /// **'Danger'**
  String get danger;

  /// No description provided for @sampleLabel.
  ///
  /// In en, this message translates to:
  /// **'item name'**
  String get sampleLabel;

  /// No description provided for @sampleHint.
  ///
  /// In en, this message translates to:
  /// **'Enter item name'**
  String get sampleHint;

  /// No description provided for @sampleHelper.
  ///
  /// In en, this message translates to:
  /// **'Helper text goes here'**
  String get sampleHelper;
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
      <String>['en', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
