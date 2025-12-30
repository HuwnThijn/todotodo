import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../gen/assets.gen.dart';
import '../database/database_function.dart';
import 'messagingservice.dart';
import 'setup_service_locator.dart';
class Shared {
  static final Shared _instance = Shared();

  final character = 'data:image/jpeg;base64,';
  static Shared get instance => _instance;
  final brightness =
      WidgetsBinding.instance.platformDispatcher.platformBrightness;

  late final bool _isSplash;

  Shared() {
    _language = languages.first;
    _currency = currencies.first;
  }

  final coinsdefult = 200;

  final coinsChat = 20;

  late String _numberSeparatorFormat;

  bool get isSplash => _isSplash;

  String get numberSeparatorFormat => _numberSeparatorFormat;

  final defaultNumberSeparatorFormat = '#,###';

  late Map<String, String> _language;

  late Map<String, String> _currency;

  Map<String, String> get language => _language;

  Map<String, String> get currency => _currency;

  Locale get locale => Locale(_language['code'] ?? 'en');

  Locale get currencyLocale => Locale('', _currency['code'] ?? 'USD');

  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  late PackageInfo _packageInfo;

  PackageInfo get packageInfo => _packageInfo;

  late BuildContext cacheContext;

  bool isShowAds = true;

  String adUnitIdBanner = '';

  String adUnitIdInterstitial = '';

  void setContext(BuildContext context) {
    cacheContext = context;
  }

  void setNumberSeparatorFormat(String numberSeparatorFormat) {
    _numberSeparatorFormat = numberSeparatorFormat;
  }

  void setIsSplash(bool isSplash) {
    _isSplash = isSplash;
  }

  void setPackageInfo(PackageInfo packageInfo) {
    _packageInfo = packageInfo;
  }

  void setLanguage(Map<String, String> language, {bool save = true}) {
    _language = language;
    if (save) {
      DatabaseFunction.instance.saveLanguage(language).then((value) {
        serviceLocator.get<MessagingService>().send(
          channel: MessageChannel.changedLanguage,
          parameter: '',
        );
      });
    }
  }

  void setCurrency(Map<String, String> currency, {bool save = true}) {
    _currency = currency;
    if (save) {
      DatabaseFunction.instance.saveCurrency(currency).then((value) {
        serviceLocator.get<MessagingService>().send(
          channel: MessageChannel.changedCurrency,
          parameter: '',
        );
      });
    }
  }

  void setThemeMode(ThemeMode themeMode, {bool save = true}) {
    _themeMode = themeMode;
    if (save) {}
  }

  ThemeData get theme => Theme.of(context);

  BuildContext get context => cacheContext;
  bool get isDarkMode => brightness == Brightness.dark;
  bool get isLightMode => brightness == Brightness.light;

  final List<Map<String, String>> languages = [
    {
      "name": "English",
      'code': 'en',
      "asset": AssetsImages.flags.unitedKingdom.path,
    },
    {"name": "中文", 'code': 'zh', "asset": AssetsImages.flags.china.path},
    {"name": "日本語", 'code': 'ja', "asset": AssetsImages.flags.japan.path},
    {"name": "한국어", 'code': 'ko', "asset": AssetsImages.flags.southKorea.path},
    {"name": "Español", 'code': 'es', "asset": AssetsImages.flags.spain.path},
    {
      "name": "Português",
      'code': 'pt',
      "asset": AssetsImages.flags.portugal.path,
    },
    {"name": "Français", 'code': 'fr', "asset": AssetsImages.flags.france.path},
    {
      "name": "Tiếng Việt",
      'code': 'vi',
      "asset": AssetsImages.flags.vietnam.path,
    },
  ];

  final List<Map<String, String>> currencies = [
    {
      "code": "USD",
      "symbol": "\$",
      "name": "United States Dollar",
      "asset": AssetsImages.flags.unitedStates.path,
    },
    {
      "code": "EUR",
      "symbol": "€",
      "name": "Euro",
      "asset": AssetsImages.flags.european.path,
    },
    {
      "code": "JPY",
      "symbol": "¥",
      "name": "Japanese Yen",
      "asset": AssetsImages.flags.japan.path,
    },
    {
      "code": "GBP",
      "symbol": "£",
      "name": "British Pound Sterling",
      "asset": AssetsImages.flags.unitedKingdom.path,
    },
    {
      "code": "CNY",
      "symbol": "¥",
      "name": "Chinese Yuan Renminbi",
      "asset": AssetsImages.flags.china.path,
    },
    {
      "code": "KRW",
      "symbol": "₩",
      "name": "South Korean Won",
      "asset": AssetsImages.flags.southKorea.path,
    },
    {
      "code": "AUD",
      "symbol": "A\$",
      "name": "Australian Dollar",
      "asset": AssetsImages.flags.australia.path,
    },
    {
      "code": "CAD",
      "symbol": "C\$",
      "name": "Canadian Dollar",
      "asset": AssetsImages.flags.canada.path,
    },
    {
      "code": "HKD",
      "symbol": "HK\$",
      "name": "Hong Kong Dollar",
      "asset": AssetsImages.flags.hongKong.path,
    },
    {
      "code": "CHF",
      "symbol": "CHF",
      "name": "Swiss Franc",
      "asset": AssetsImages.flags.switzerland.path,
    },
    {
      "code": "NZD",
      "symbol": "NZ\$",
      "name": "New Zealand Dollar",
      "asset": AssetsImages.flags.newZealand.path,
    },
    {
      "code": "VND",
      "symbol": "₫",
      "name": "Vietnamese Dong",
      "asset": AssetsImages.flags.vietnam.path,
    },
    {
      "code": "BRL",
      "symbol": "R\$",
      "name": "Brazilian Real",
      "asset": AssetsImages.flags.portugal.path,
    },
    {
      "code": "MXN",
      "symbol": "MX\$",
      "name": "Mexican Peso",
      "asset": AssetsImages.flags.spain.path,
    },
  ];
}
