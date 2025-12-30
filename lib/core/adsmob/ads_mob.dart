// import 'package:google_mobile_ads/google_mobile_ads.dart';
// import 'package:oziquitsmoking/core/enums/ads_unitid_enum.dart';
// import 'package:oziquitsmoking/core/provider/shared.dart';

// const int maxFailedLoadAttempts = 3;

// class AdmobController {
//   RewardedInterstitialAd? _rewardedInterstitialAd;

//   InterstitialAd? _interstitialAd;

//   AppOpenAd? _appOpenAd;

//   bool _isShowingAd = false;

//   static final AdRequest request = AdRequest(
//     keywords: <String>['foo', 'bar'],
//     contentUrl: 'http://foo.com/bar.html',
//     nonPersonalizedAds: true,
//   );

//   int _numRewardedInterstitialLoadAttempts = 0;

//   void createRewardedInterstitialAd() {
//     final id = AdsUnitidEnum.rewardedInterstitialAd.unitId;
//     if (id.isEmpty) {
//       print('RewardedInterstitialAd unit id empty; skipping load.');
//       return;
//     }
//     RewardedInterstitialAd.load(
//       adUnitId: id,
//       request: request,
//       rewardedInterstitialAdLoadCallback: RewardedInterstitialAdLoadCallback(
//         onAdLoaded: (RewardedInterstitialAd ad) {
//           print('$ad loaded.');
//           _rewardedInterstitialAd = ad;
//           _numRewardedInterstitialLoadAttempts = 0;
//         },
//         onAdFailedToLoad: (LoadAdError error) {
//           print('RewardedInterstitialAd failed to load: $error');
//           _rewardedInterstitialAd = null;
//           _numRewardedInterstitialLoadAttempts += 1;
//           if (_numRewardedInterstitialLoadAttempts < maxFailedLoadAttempts) {
//             createRewardedInterstitialAd();
//           }
//         },
//       ),
//     );
//   }

//   void showRewardedInterstitialAd({Function()? callback}) {
//     if (_rewardedInterstitialAd == null) {
//       print('Warning: attempt to show rewarded interstitial before loaded.');
//       return;
//     }
//     _rewardedInterstitialAd!.fullScreenContentCallback =
//         FullScreenContentCallback(
//           onAdShowedFullScreenContent: (RewardedInterstitialAd ad) =>
//               print('$ad onAdShowedFullScreenContent.'),
//           onAdDismissedFullScreenContent: (RewardedInterstitialAd ad) {
//             print('$ad onAdDismissedFullScreenContent.');
//             ad.dispose();
//             createRewardedInterstitialAd();
//             callback?.call();
//           },
//           onAdFailedToShowFullScreenContent:
//               (RewardedInterstitialAd ad, AdError error) {
//                 print('$ad onAdFailedToShowFullScreenContent: $error');
//                 ad.dispose();
//                 createRewardedInterstitialAd();
//               },
//         );

//     _rewardedInterstitialAd!.setImmersiveMode(true);
//     _rewardedInterstitialAd!.show(
//       onUserEarnedReward: (AdWithoutView ad, RewardItem reward) {
//         print('$ad with reward $RewardItem(${reward.amount}, ${reward.type})');
//       },
//     );
//     _rewardedInterstitialAd = null;
//   }

//   Future<void> createInterstitialAd() async {
//     final id = AdsUnitidEnum.interstitialAd.unitId;
//     if (id.isEmpty) {
//       print('InterstitialAd unit id empty; skipping load.');
//       return;
//     }
//     await InterstitialAd.load(
//       adUnitId: id,
//       request: request,
//       adLoadCallback: InterstitialAdLoadCallback(
//         onAdLoaded: (InterstitialAd ad) {
//           print('$ad loaded.');
//           _interstitialAd = ad;
//           _numRewardedInterstitialLoadAttempts = 0;
//         },
//         onAdFailedToLoad: (LoadAdError error) {
//           print('RewardedInterstitialAd failed to load: $error');
//           _rewardedInterstitialAd = null;
//           _numRewardedInterstitialLoadAttempts += 1;
//           if (_numRewardedInterstitialLoadAttempts < maxFailedLoadAttempts) {
//             createRewardedInterstitialAd();
//           }
//         },
//       ),
//     );
//   }

//   void showInterstitialAd({Function()? callback}) {
//     if (_numRewardedInterstitialLoadAttempts >= maxFailedLoadAttempts) {
//       if (Shared.instance.isShowAds) {
//         if (_interstitialAd == null) {
//           print('Warning: attempt to show interstitial before loaded.');
//           callback?.call();
//           return;
//         }
//         _interstitialAd!.fullScreenContentCallback = FullScreenContentCallback(
//           onAdShowedFullScreenContent: (InterstitialAd ad) =>
//               print('$ad onAdShowedFullScreenContent.'),
//           onAdDismissedFullScreenContent: (InterstitialAd ad) {
//             print('$ad onAdDismissedFullScreenContent.');
//             ad.dispose();
//             createInterstitialAd();
//             callback?.call();
//           },
//           onAdFailedToShowFullScreenContent:
//               (InterstitialAd ad, AdError error) {
//                 print('$ad onAdFailedToShowFullScreenContent: $error');
//                 ad.dispose();
//                 createInterstitialAd();
//               },
//         );

//         _interstitialAd!.setImmersiveMode(true);
//         _interstitialAd!.show();
//         _interstitialAd = null;
//       } else {
//         print('Ads are not enabled.');
//         callback?.call();
//       }
//     } else {
//       print('Ads are not enabled.');
//       _numRewardedInterstitialLoadAttempts += 1;
//       callback?.call();
//     }
//   }

//   Future<void> loadAd({Function(bool isSucess)? onLoad}) => AppOpenAd.load(
//     adUnitId: AdsUnitidEnum.appOpenAd.unitId,
//     request: const AdRequest(),
//     adLoadCallback: AppOpenAdLoadCallback(
//       onAdLoaded: (ad) {
//         _appOpenAd = ad;
//         print('✅ AppOpenAd loaded');
//         onLoad?.call(true);
//         //showAdIfAvailable();
//       },
//       onAdFailedToLoad: (error) {
//         print('❌ Failed to load AppOpenAd: $error');
//         _appOpenAd = null;
//         onLoad?.call(false);
//       },
//     ),
//   );

//   void showAdIfAvailable({Function()? callback}) async {
//     if (_isShowingAd) {
//       callback?.call();
//       return;
//     }

//     if (_appOpenAd == null) {
//       await loadAd();
//       callback?.call();
//       return;
//     }

//     _appOpenAd!.fullScreenContentCallback = FullScreenContentCallback(
//       onAdShowedFullScreenContent: (ad) => _isShowingAd = true,
//       onAdDismissedFullScreenContent: (ad) {
//         _isShowingAd = false;
//         ad.dispose();
//         loadAd();
//         callback?.call();
//       },
//       onAdFailedToShowFullScreenContent: (ad, error) {
//         _isShowingAd = false;
//         ad.dispose();
//         loadAd();
//         callback?.call();
//       },
//     );

//     _appOpenAd!.show();
//     _appOpenAd = null;
//   }
// }
