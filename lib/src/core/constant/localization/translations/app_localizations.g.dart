import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.g.dart';
import 'app_localizations_kk.g.dart';
import 'app_localizations_ru.g.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'translations/app_localizations.g.dart';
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
    Locale('kk'),
    Locale('ru'),
  ];

  /// No description provided for @addCard.
  ///
  /// In en, this message translates to:
  /// **'Add card'**
  String get addCard;

  /// No description provided for @addNewAddress.
  ///
  /// In en, this message translates to:
  /// **'Add new address'**
  String get addNewAddress;

  /// No description provided for @addToBasket.
  ///
  /// In en, this message translates to:
  /// **'Add to basket'**
  String get addToBasket;

  /// No description provided for @addedToBasket.
  ///
  /// In en, this message translates to:
  /// **'added to basket'**
  String get addedToBasket;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @aktobe.
  ///
  /// In en, this message translates to:
  /// **'Aktobe'**
  String get aktobe;

  /// No description provided for @allowCameraAccessInSettings.
  ///
  /// In en, this message translates to:
  /// **'Allow camera access in settings'**
  String get allowCameraAccessInSettings;

  /// No description provided for @allowPhotoAccessInSettings.
  ///
  /// In en, this message translates to:
  /// **'Allow photo access in settings'**
  String get allowPhotoAccessInSettings;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @analogs.
  ///
  /// In en, this message translates to:
  /// **'Analogs'**
  String get analogs;

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'product_catalog'**
  String get appTitle;

  /// No description provided for @applicationMethod.
  ///
  /// In en, this message translates to:
  /// **'Application method'**
  String get applicationMethod;

  /// No description provided for @areYouSureYouWantToLogOutOfYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out of your account?'**
  String get areYouSureYouWantToLogOutOfYourAccount;

  /// No description provided for @basket.
  ///
  /// In en, this message translates to:
  /// **'Basket'**
  String get basket;

  /// No description provided for @basketChanges.
  ///
  /// In en, this message translates to:
  /// **'Basket changes'**
  String get basketChanges;

  /// No description provided for @basketIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Basket is empty'**
  String get basketIsEmpty;

  /// No description provided for @bonus.
  ///
  /// In en, this message translates to:
  /// **'Bonus'**
  String get bonus;

  /// No description provided for @bonusOnline.
  ///
  /// In en, this message translates to:
  /// **'bonus for online purchase'**
  String get bonusOnline;

  /// No description provided for @buyAtCostWithPremium.
  ///
  /// In en, this message translates to:
  /// **'Buy at cost\n with Premium'**
  String get buyAtCostWithPremium;

  /// No description provided for @canLoading.
  ///
  /// In en, this message translates to:
  /// **'Pull up to load more'**
  String get canLoading;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @card.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get card;

  /// No description provided for @cardCvvHint.
  ///
  /// In en, this message translates to:
  /// **'CVV'**
  String get cardCvvHint;

  /// No description provided for @cardCvvLabel.
  ///
  /// In en, this message translates to:
  /// **'CVV'**
  String get cardCvvLabel;

  /// No description provided for @cardDateInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid date'**
  String get cardDateInvalid;

  /// No description provided for @cardExpired.
  ///
  /// In en, this message translates to:
  /// **'Card expired'**
  String get cardExpired;

  /// No description provided for @cardExpiryFormat.
  ///
  /// In en, this message translates to:
  /// **'Format: MM/YY'**
  String get cardExpiryFormat;

  /// No description provided for @cardExpiryHint.
  ///
  /// In en, this message translates to:
  /// **'MM/YY'**
  String get cardExpiryHint;

  /// No description provided for @cardExpiryLabel.
  ///
  /// In en, this message translates to:
  /// **'Expiry date'**
  String get cardExpiryLabel;

  /// No description provided for @cardNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter name and surname'**
  String get cardNameHint;

  /// No description provided for @cardNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name and surname'**
  String get cardNameLabel;

  /// No description provided for @cardNameMinLength.
  ///
  /// In en, this message translates to:
  /// **'Minimum 2 characters'**
  String get cardNameMinLength;

  /// No description provided for @cardNumberHint.
  ///
  /// In en, this message translates to:
  /// **'0000 0000 0000 0000'**
  String get cardNumberHint;

  /// No description provided for @cardNumberInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid card number'**
  String get cardNumberInvalid;

  /// No description provided for @cardNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Card number'**
  String get cardNumberLabel;

  /// No description provided for @cardNumberOnlyDigits.
  ///
  /// In en, this message translates to:
  /// **'Card number must contain only digits'**
  String get cardNumberOnlyDigits;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePassword;

  /// No description provided for @changePhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Change phone number'**
  String get changePhoneNumber;

  /// No description provided for @choose.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get choose;

  /// No description provided for @chooseTimeWindow.
  ///
  /// In en, this message translates to:
  /// **'Choose time window:'**
  String get chooseTimeWindow;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @completePurchase.
  ///
  /// In en, this message translates to:
  /// **'Complete purchase'**
  String get completePurchase;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @confirmOrder.
  ///
  /// In en, this message translates to:
  /// **'Confirm order'**
  String get confirmOrder;

  /// No description provided for @continueShopping.
  ///
  /// In en, this message translates to:
  /// **'Continue shopping'**
  String get continueShopping;

  /// No description provided for @continueTo.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueTo;

  /// No description provided for @contraindications.
  ///
  /// In en, this message translates to:
  /// **'Contraindications'**
  String get contraindications;

  /// No description provided for @courier.
  ///
  /// In en, this message translates to:
  /// **'Courier'**
  String get courier;

  /// No description provided for @courierComment.
  ///
  /// In en, this message translates to:
  /// **'Courier comment'**
  String get courierComment;

  /// No description provided for @courierDeliveryTime.
  ///
  /// In en, this message translates to:
  /// **'Courier delivery will be made at the selected time:\n{day}, {from} - {to}'**
  String courierDeliveryTime(String day, String from, String to);

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'If you are new here, please create a new account'**
  String get createAccount;

  /// No description provided for @createNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Create a new password'**
  String get createNewPassword;

  /// No description provided for @createPassword.
  ///
  /// In en, this message translates to:
  /// **'Create password'**
  String get createPassword;

  /// No description provided for @cvvLength.
  ///
  /// In en, this message translates to:
  /// **'CVV must contain 3-4 digits'**
  String get cvvLength;

  /// No description provided for @cvvOnlyDigits.
  ///
  /// In en, this message translates to:
  /// **'CVV must contain only digits'**
  String get cvvOnlyDigits;

  /// No description provided for @dataUpdated.
  ///
  /// In en, this message translates to:
  /// **'Data updated successfully'**
  String get dataUpdated;

  /// No description provided for @decoration.
  ///
  /// In en, this message translates to:
  /// **'Decoration'**
  String get decoration;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccount;

  /// No description provided for @delivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get delivery;

  /// No description provided for @deliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'Delivery address'**
  String get deliveryAddress;

  /// No description provided for @deliveryEnsurePresence.
  ///
  /// In en, this message translates to:
  /// **'Please ensure that you will be at the place'**
  String get deliveryEnsurePresence;

  /// No description provided for @deliveryMethod.
  ///
  /// In en, this message translates to:
  /// **'Delivery method: {method}'**
  String deliveryMethod(Object method);

  /// No description provided for @deliveryMethodTxt.
  ///
  /// In en, this message translates to:
  /// **'Delivery method'**
  String get deliveryMethodTxt;

  /// No description provided for @deliveryTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Delivery tomorrow'**
  String get deliveryTomorrow;

  /// No description provided for @deliveryTomorrowDesc.
  ///
  /// In en, this message translates to:
  /// **'You placed your order 3 hours before store closing. Courier delivery is available tomorrow.'**
  String get deliveryTomorrowDesc;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @doYouHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Do you have an account?'**
  String get doYouHaveAnAccount;

  /// No description provided for @documents.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get documents;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAccount;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @enterFirstName.
  ///
  /// In en, this message translates to:
  /// **'Enter first name'**
  String get enterFirstName;

  /// No description provided for @enterFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get enterFullName;

  /// No description provided for @enterLastName.
  ///
  /// In en, this message translates to:
  /// **'Enter last name'**
  String get enterLastName;

  /// No description provided for @enterName.
  ///
  /// In en, this message translates to:
  /// **'Enter name'**
  String get enterName;

  /// No description provided for @enterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter Password'**
  String get enterPassword;

  /// No description provided for @enterPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'Enter phone number'**
  String get enterPhoneHint;

  /// No description provided for @enterPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter phone number'**
  String get enterPhoneNumber;

  /// No description provided for @enterPhoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter phone number'**
  String get enterPhoneTitle;

  /// No description provided for @enterRecipientPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter recipient\'s phone number'**
  String get enterRecipientPhone;

  /// No description provided for @enterSmsCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the code from SMS sent to the number'**
  String get enterSmsCode;

  /// No description provided for @enterStreet.
  ///
  /// In en, this message translates to:
  /// **'Enter street'**
  String get enterStreet;

  /// No description provided for @entrance.
  ///
  /// In en, this message translates to:
  /// **'Entrance'**
  String get entrance;

  /// No description provided for @entranceNumber.
  ///
  /// In en, this message translates to:
  /// **'Entrance number'**
  String get entranceNumber;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @errorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get errorOccurred;

  /// No description provided for @errorWithMessage.
  ///
  /// In en, this message translates to:
  /// **'Error: {message}'**
  String errorWithMessage(Object message);

  /// No description provided for @failedToLoadAddresses.
  ///
  /// In en, this message translates to:
  /// **'Failed to load addresses'**
  String get failedToLoadAddresses;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get firstName;

  /// No description provided for @flat.
  ///
  /// In en, this message translates to:
  /// **'Flat'**
  String get flat;

  /// No description provided for @flatNumber.
  ///
  /// In en, this message translates to:
  /// **'Flat number'**
  String get flatNumber;

  /// No description provided for @floor.
  ///
  /// In en, this message translates to:
  /// **'Floor'**
  String get floor;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'I forgot my password'**
  String get forgotPassword;

  /// No description provided for @freeDelivery.
  ///
  /// In en, this message translates to:
  /// **'Free delivery'**
  String get freeDelivery;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @getCode.
  ///
  /// In en, this message translates to:
  /// **'Get code'**
  String get getCode;

  /// No description provided for @goToBasket.
  ///
  /// In en, this message translates to:
  /// **'Go to basket'**
  String get goToBasket;

  /// No description provided for @goToMainPage.
  ///
  /// In en, this message translates to:
  /// **'Go to main page'**
  String get goToMainPage;

  /// No description provided for @happyToSeeYouAgain.
  ///
  /// In en, this message translates to:
  /// **'Happy to see you again'**
  String get happyToSeeYouAgain;

  /// No description provided for @homaTab.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homaTab;

  /// No description provided for @imageError.
  ///
  /// In en, this message translates to:
  /// **'Image Error'**
  String get imageError;

  /// No description provided for @inTheSupermarket.
  ///
  /// In en, this message translates to:
  /// **'In the supermarket'**
  String get inTheSupermarket;

  /// No description provided for @incorrectEmail.
  ///
  /// In en, this message translates to:
  /// **'Incorrect Email'**
  String get incorrectEmail;

  /// No description provided for @infoMissing.
  ///
  /// In en, this message translates to:
  /// **'No information available'**
  String get infoMissing;

  /// No description provided for @intercom.
  ///
  /// In en, this message translates to:
  /// **'Intercom'**
  String get intercom;

  /// No description provided for @intercomNumber.
  ///
  /// In en, this message translates to:
  /// **'Intercom number'**
  String get intercomNumber;

  /// No description provided for @itemsInOrder.
  ///
  /// In en, this message translates to:
  /// **'Items in order'**
  String get itemsInOrder;

  /// No description provided for @kazakh.
  ///
  /// In en, this message translates to:
  /// **'Kazakh'**
  String get kazakh;

  /// No description provided for @kzShort.
  ///
  /// In en, this message translates to:
  /// **'KZ'**
  String get kzShort;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get lastName;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading..'**
  String get loading;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @my.
  ///
  /// In en, this message translates to:
  /// **'My'**
  String get my;

  /// No description provided for @myAddresses.
  ///
  /// In en, this message translates to:
  /// **'My addresses'**
  String get myAddresses;

  /// No description provided for @myData.
  ///
  /// In en, this message translates to:
  /// **'My data'**
  String get myData;

  /// No description provided for @myOrders.
  ///
  /// In en, this message translates to:
  /// **'My orders'**
  String get myOrders;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @newPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter new password'**
  String get newPasswordHint;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordLabel;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @noExtraCharge.
  ///
  /// In en, this message translates to:
  /// **'No extra charge'**
  String get noExtraCharge;

  /// No description provided for @noProducts.
  ///
  /// In en, this message translates to:
  /// **'No products'**
  String get noProducts;

  /// No description provided for @noSavedCards.
  ///
  /// In en, this message translates to:
  /// **'No saved cards'**
  String get noSavedCards;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get notAvailable;

  /// No description provided for @notSpecified.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get notSpecified;

  /// No description provided for @nothingFound.
  ///
  /// In en, this message translates to:
  /// **'We didn\'t find anything for your\nrequest'**
  String get nothingFound;

  /// No description provided for @onboardingDesc1.
  ///
  /// In en, this message translates to:
  /// **'Convenient search, up-to-date prices and pharmacies near you — all in one app'**
  String get onboardingDesc1;

  /// No description provided for @onboardingDesc2.
  ///
  /// In en, this message translates to:
  /// **'Search by name, purpose or category — the right medicine is always at hand.'**
  String get onboardingDesc2;

  /// No description provided for @onboardingDesc3.
  ///
  /// In en, this message translates to:
  /// **'Collect points, get cashback and save on regular purchases.'**
  String get onboardingDesc3;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Welcome to the pharmacy network'**
  String get onboardingTitle1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Fast and convenient medicine search'**
  String get onboardingTitle2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Bonuses and personal discounts'**
  String get onboardingTitle3;

  /// No description provided for @openOrderDetails.
  ///
  /// In en, this message translates to:
  /// **'Open order details'**
  String get openOrderDetails;

  /// No description provided for @order.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get order;

  /// No description provided for @orderAmount.
  ///
  /// In en, this message translates to:
  /// **'Order amount'**
  String get orderAmount;

  /// No description provided for @orderHistory.
  ///
  /// In en, this message translates to:
  /// **'Order history'**
  String get orderHistory;

  /// No description provided for @orderPlacement.
  ///
  /// In en, this message translates to:
  /// **'Order placement'**
  String get orderPlacement;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @passwordChangedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully'**
  String get passwordChangedSuccess;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @pay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get pay;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @paymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed'**
  String get paymentFailed;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment method'**
  String get paymentMethod;

  /// No description provided for @personalData.
  ///
  /// In en, this message translates to:
  /// **'Personal data'**
  String get personalData;

  /// No description provided for @pharmacy.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy'**
  String get pharmacy;

  /// No description provided for @pharmacyOnlyAktobe.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy is only available in Aktobe'**
  String get pharmacyOnlyAktobe;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneLabel;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// No description provided for @pickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get pickup;

  /// No description provided for @pickupFromHere.
  ///
  /// In en, this message translates to:
  /// **'Pick up from here'**
  String get pickupFromHere;

  /// No description provided for @pickupOrderInstruction.
  ///
  /// In en, this message translates to:
  /// **'Pick up your order within 48 hours, otherwise it will be canceled'**
  String get pickupOrderInstruction;

  /// No description provided for @pickupOrderWaiting.
  ///
  /// In en, this message translates to:
  /// **'The order will be waiting for you for {hours} hours. Please pick it up on time, otherwise it will be canceled.'**
  String pickupOrderWaiting(String hours);

  /// No description provided for @pleaseSelectCard.
  ///
  /// In en, this message translates to:
  /// **'Please select a card'**
  String get pleaseSelectCard;

  /// No description provided for @popular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get popular;

  /// No description provided for @priceChanged.
  ///
  /// In en, this message translates to:
  /// **'Price changed'**
  String get priceChanged;

  /// No description provided for @products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get products;

  /// No description provided for @productsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String productsCount(Object count);

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @recipientPhone.
  ///
  /// In en, this message translates to:
  /// **'Recipient\'s phone number'**
  String get recipientPhone;

  /// No description provided for @recommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommended;

  /// No description provided for @refreshComplete.
  ///
  /// In en, this message translates to:
  /// **'Successfully updated!'**
  String get refreshComplete;

  /// No description provided for @refreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get refreshFailed;

  /// No description provided for @refreshIdle.
  ///
  /// In en, this message translates to:
  /// **'Pull down to refresh'**
  String get refreshIdle;

  /// No description provided for @refreshRelease.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refreshRelease;

  /// No description provided for @refreshing.
  ///
  /// In en, this message translates to:
  /// **'Refreshing...'**
  String get refreshing;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @registration.
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get registration;

  /// No description provided for @repeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get repeat;

  /// No description provided for @repeatPassword.
  ///
  /// In en, this message translates to:
  /// **'Repeat password'**
  String get repeatPassword;

  /// No description provided for @repeatPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Repeat your password'**
  String get repeatPasswordHint;

  /// No description provided for @repeatPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeat password'**
  String get repeatPasswordLabel;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'Required field'**
  String get requiredField;

  /// No description provided for @requiredFieldToFillIn.
  ///
  /// In en, this message translates to:
  /// **'Required field to fill in'**
  String get requiredFieldToFillIn;

  /// No description provided for @restoreAccess.
  ///
  /// In en, this message translates to:
  /// **'Restore access'**
  String get restoreAccess;

  /// No description provided for @returnToPayment.
  ///
  /// In en, this message translates to:
  /// **'Return to payment'**
  String get returnToPayment;

  /// No description provided for @ruShort.
  ///
  /// In en, this message translates to:
  /// **'RU'**
  String get ruShort;

  /// No description provided for @russian.
  ///
  /// In en, this message translates to:
  /// **'Russian'**
  String get russian;

  /// No description provided for @saleProducts.
  ///
  /// In en, this message translates to:
  /// **'Sale products'**
  String get saleProducts;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @savedCards.
  ///
  /// In en, this message translates to:
  /// **'Saved payment cards'**
  String get savedCards;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @searchByName.
  ///
  /// In en, this message translates to:
  /// **'Search by name'**
  String get searchByName;

  /// No description provided for @searchProducts.
  ///
  /// In en, this message translates to:
  /// **'Search products'**
  String get searchProducts;

  /// No description provided for @selectDeliveryMethod.
  ///
  /// In en, this message translates to:
  /// **'Select delivery method'**
  String get selectDeliveryMethod;

  /// No description provided for @selectDeliveryType.
  ///
  /// In en, this message translates to:
  /// **'Please select delivery type'**
  String get selectDeliveryType;

  /// No description provided for @selectPharmacyOnMap.
  ///
  /// In en, this message translates to:
  /// **'Select a pharmacy on the map to place an order'**
  String get selectPharmacyOnMap;

  /// No description provided for @selected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selected;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @sendAgain.
  ///
  /// In en, this message translates to:
  /// **'Send again in 00:{SECONDS} s '**
  String sendAgain(Object SECONDS);

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @shopWorkingHours.
  ///
  /// In en, this message translates to:
  /// **'The shop is open from {open} to {close}.'**
  String shopWorkingHours(String close, String open);

  /// No description provided for @specifications.
  ///
  /// In en, this message translates to:
  /// **'Specifications'**
  String get specifications;

  /// No description provided for @specifyDeliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'Specify delivery address'**
  String get specifyDeliveryAddress;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @startSearch.
  ///
  /// In en, this message translates to:
  /// **'Start search'**
  String get startSearch;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @storageConditions.
  ///
  /// In en, this message translates to:
  /// **'Storage conditions'**
  String get storageConditions;

  /// No description provided for @street.
  ///
  /// In en, this message translates to:
  /// **'Street'**
  String get street;

  /// No description provided for @supermarket.
  ///
  /// In en, this message translates to:
  /// **'Supermarket'**
  String get supermarket;

  /// No description provided for @support.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get support;

  /// No description provided for @supportService.
  ///
  /// In en, this message translates to:
  /// **'Support service'**
  String get supportService;

  /// No description provided for @surname.
  ///
  /// In en, this message translates to:
  /// **'Surname'**
  String get surname;

  /// No description provided for @switchToWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Switch to WhatsApp'**
  String get switchToWhatsApp;

  /// No description provided for @thankYouForOrder.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your order'**
  String get thankYouForOrder;

  /// No description provided for @theBasketIsWaitingToBeFilled.
  ///
  /// In en, this message translates to:
  /// **'The basket is waiting to be filled.'**
  String get theBasketIsWaitingToBeFilled;

  /// No description provided for @theMinimumPasswordLengthIs6.
  ///
  /// In en, this message translates to:
  /// **'The minimum password length is 6'**
  String get theMinimumPasswordLengthIs6;

  /// No description provided for @theresNothingYet.
  ///
  /// In en, this message translates to:
  /// **'There\'s nothing yet'**
  String get theresNothingYet;

  /// No description provided for @tickets.
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get tickets;

  /// No description provided for @toContactSupportPleaseGoToWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'To contact support, please go to WhatsApp.'**
  String get toContactSupportPleaseGoToWhatsApp;

  /// No description provided for @toTheCatalog.
  ///
  /// In en, this message translates to:
  /// **'To the catalog'**
  String get toTheCatalog;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @tryAgainOrOtherMethod.
  ///
  /// In en, this message translates to:
  /// **'Try again or choose another payment method'**
  String get tryAgainOrOtherMethod;

  /// No description provided for @videoInitError.
  ///
  /// In en, this message translates to:
  /// **'Video initialization error'**
  String get videoInitError;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome!'**
  String get welcome;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back!'**
  String get welcomeBack;

  /// No description provided for @whichFloor.
  ///
  /// In en, this message translates to:
  /// **'Which floor'**
  String get whichFloor;

  /// No description provided for @write.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get write;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @youWillLikeIt.
  ///
  /// In en, this message translates to:
  /// **'You will like it'**
  String get youWillLikeIt;

  /// No description provided for @yourFavoritesListIsCurrentlyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your favorites\n list is currently empty.'**
  String get yourFavoritesListIsCurrentlyEmpty;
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
      <String>['en', 'kk', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'kk':
      return AppLocalizationsKk();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
