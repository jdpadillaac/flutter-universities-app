import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_es.dart';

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
  static const List<Locale> supportedLocales = <Locale>[Locale('es')];

  /// Application title shown in the task switcher and MaterialApp.
  ///
  /// In es, this message translates to:
  /// **'Universidades'**
  String get appTitle;

  /// Caption above the universities list header (static label).
  ///
  /// In es, this message translates to:
  /// **'Estados Unidos'**
  String get unitedStatesCaption;

  /// Main title on the universities list screen.
  ///
  /// In es, this message translates to:
  /// **'Universidades'**
  String get universitiesTitle;

  /// Accessibility label for switching to list layout.
  ///
  /// In es, this message translates to:
  /// **'Ver como lista'**
  String get viewAsList;

  /// Accessibility label for switching to grid layout.
  ///
  /// In es, this message translates to:
  /// **'Ver como cuadrícula'**
  String get viewAsGrid;

  /// Message shown while loading the next page of universities.
  ///
  /// In es, this message translates to:
  /// **'Cargando más…'**
  String get loadingMore;

  /// Title in the university detail app bar.
  ///
  /// In es, this message translates to:
  /// **'Detalle'**
  String get detailTitle;

  /// Tooltip and semantics label for the back action on detail.
  ///
  /// In es, this message translates to:
  /// **'Volver'**
  String get backTooltip;

  /// Label for picking an image from the camera.
  ///
  /// In es, this message translates to:
  /// **'Cámara'**
  String get camera;

  /// Label for picking an image from the photo gallery.
  ///
  /// In es, this message translates to:
  /// **'Galería'**
  String get gallery;

  /// Button label to replace the current university image.
  ///
  /// In es, this message translates to:
  /// **'Cambiar'**
  String get changeImage;

  /// Label for the state or province field on detail.
  ///
  /// In es, this message translates to:
  /// **'Estado / provincia'**
  String get stateProvinceLabel;

  /// Label for the domain field on detail.
  ///
  /// In es, this message translates to:
  /// **'Dominio'**
  String get domainLabel;

  /// Label for the website links section on detail.
  ///
  /// In es, this message translates to:
  /// **'Sitio web'**
  String get websiteLabel;

  /// Placeholder when optional university data is missing.
  ///
  /// In es, this message translates to:
  /// **'No disponible'**
  String get notAvailable;

  /// Label for the student count input on detail.
  ///
  /// In es, this message translates to:
  /// **'Número de estudiantes'**
  String get studentCountLabel;

  /// Button label to save the student count.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// Button label to reload universities after an error.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get retry;

  /// Message when the catalog loaded successfully but is empty.
  ///
  /// In es, this message translates to:
  /// **'No hay universidades disponibles.'**
  String get emptyUniversities;

  /// Message on detail when the university id does not exist.
  ///
  /// In es, this message translates to:
  /// **'No se encontró la universidad.'**
  String get universityNotFound;

  /// Button to navigate back to the list from not-found detail.
  ///
  /// In es, this message translates to:
  /// **'Volver a la lista'**
  String get backToList;

  /// Snack bar message after saving student count.
  ///
  /// In es, this message translates to:
  /// **'Guardado correctamente.'**
  String get savedSuccess;

  /// Validation error when the student count field is empty.
  ///
  /// In es, this message translates to:
  /// **'Ingresa un número de estudiantes.'**
  String get studentCountEmpty;

  /// Validation error when input is not an integer.
  ///
  /// In es, this message translates to:
  /// **'El valor debe ser un número entero.'**
  String get studentCountNotANumber;

  /// Validation error when student count is zero or negative.
  ///
  /// In es, this message translates to:
  /// **'El valor debe ser mayor que cero.'**
  String get studentCountMustBePositive;

  /// Validation error when student count exceeds the allowed maximum.
  ///
  /// In es, this message translates to:
  /// **'El valor no puede superar 1.000.000.'**
  String get studentCountTooLarge;

  /// User-facing message for network failures loading universities.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error de red. Inténtalo de nuevo.'**
  String get failureNetwork;

  /// User-facing message when the remote catalog response is invalid.
  ///
  /// In es, this message translates to:
  /// **'No se pudo procesar la respuesta.'**
  String get failureParsing;

  /// Generic fallback message for unexpected domain failures.
  ///
  /// In es, this message translates to:
  /// **'Ocurrió un error inesperado.'**
  String get failureUnexpected;

  /// User-facing message when get-by-id fails with not found.
  ///
  /// In es, this message translates to:
  /// **'No se encontró la universidad.'**
  String get failureNotFound;

  /// User-facing message when image picker permission is denied.
  ///
  /// In es, this message translates to:
  /// **'Se denegó el permiso para usar la cámara o la galería.'**
  String get failurePermissionDenied;

  /// User-facing message when the device has no available camera.
  ///
  /// In es, this message translates to:
  /// **'La cámara no está disponible en este dispositivo.'**
  String get failureCameraUnavailable;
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
      <String>['es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
