import 'dart:io';

import 'package:flutter/foundation.dart';

enum AdsUnitidEnum {
  bannerAd,
  interstitialAd,
  rewardedAd,
  rewardedInterstitialAd,
  appOpenAd,
}

extension AdsUnitidEnumExtension on AdsUnitidEnum {
  String get unitId {
    switch (this) {
      case AdsUnitidEnum.bannerAd:
        return kDebugMode
            ? Platform.isAndroid
                  ? 'ca-app-pub-3940256099942544/6300978111'
                  : 'ca-app-pub-3940256099942544/2934735716'
            : Platform.isAndroid
            ? ''
            : '';
      case AdsUnitidEnum.interstitialAd:
        return kDebugMode
            ? Platform.isAndroid
                  ? 'ca-app-pub-3940256099942544/1033173712'
                  : 'ca-app-pub-3940256099942544/4411468910'
            : Platform.isAndroid
            ? ''
            : '';
      case AdsUnitidEnum.rewardedAd:
        return kDebugMode
            ? Platform.isAndroid
                  ? 'ca-app-pub-3940256099942544/5224354917'
                  : 'ca-app-pub-3940256099942544/1712485313'
            : Platform.isAndroid
            ? ''
            : '';
      case AdsUnitidEnum.rewardedInterstitialAd:
        return kDebugMode
            ? Platform.isAndroid
                  ? 'ca-app-pub-3940256099942544/5354046379'
                  : 'ca-app-pub-3940256099942544/6978759866'
            : Platform.isAndroid
            ? ''
            : '';
      case AdsUnitidEnum.appOpenAd:
        return kDebugMode
            ? Platform.isAndroid
                  ? 'ca-app-pub-3940256099942544/9257395921'
                  : 'ca-app-pub-3940256099942544/5575463023'
            : Platform.isAndroid
            ? ''
            : '';
    }
  }
}
