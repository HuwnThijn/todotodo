import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as parser;
import 'package:html/dom.dart';

class StoreListApp {
  String _normalizeUrl(String url) {
    if (url.isEmpty) return '';
    if (url.startsWith('//')) return 'https:$url';
    if (url.startsWith('/')) return 'https://play.google.com$url';
    return url;
  }

  Future<List<Map<String, dynamic>>> fetchfetchApps({
    required String storeNameid,
  }) async {
    if (storeNameid.isEmpty) return [];

    if (Platform.isAndroid) {
      return await _fetchAppsChPlayStore(storeNameid);
    } else if (Platform.isIOS) {
      return await _fetchAppsAppStore(idStore: storeNameid);
    } else {
      throw Exception("Unsupported developer URL");
    }
    //return await _fetchAppsAppStore();
  }

  Future<List<Map<String, dynamic>>> _fetchAppsChPlayStore(
    String developerUrl,
  ) async {
    final response = await http.get(
      Uri.parse(
        'https://play.google.com/store/apps/developer?id=$developerUrl&hl=en&gl=US',
      ),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to load page");
    }

    final document = parser.parse(response.body);
    List<Element> appItems = document.querySelectorAll("div.j2FCNc");

    final appLinks = document.querySelectorAll(
      'a[href*="/store/apps/details"]',
    );

    List<Map<String, dynamic>> apps = [];

    for (var item in appItems) {
      final rating = item.querySelector("span.w2kbF")?.text ?? "";

      apps.add({
        "title": item.querySelector("span.DdYX5")?.text ?? "",
        "developer": item.querySelector("span.wMUdtb")?.text ?? "",
        "rating": rating,
        "icon": item.querySelector("img")?.attributes["src"] ?? "",
        "link": appLinks.where((linkEl) => linkEl.text == item.text).isNotEmpty
            ? _normalizeUrl(
                appLinks
                        .firstWhere((linkEl) => linkEl.text == item.text)
                        .attributes['href'] ??
                    '',
              )
            : '',
      });
    }

    return apps;
  }

  Future<List<Map<String, dynamic>>> _fetchAppsAppStore({
    String idStore = '1816150498',
  }) async {
    final url = Uri.parse(
      'https://itunes.apple.com/lookup?id=${idStore}&entity=software',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<Map<String, dynamic>> apps = [];
      final data = jsonDecode(response.body);

      final results = data['results'] as List;

      for (var item in results) {
        final appName = item['trackName'];
        final appId = item['trackId'];
        final appUrl = item['trackViewUrl'];
        final icon = item['artworkUrl100'];
        if (appName != null &&
            appId != null &&
            appUrl != null &&
            icon != null) {
          apps.add({
            "title": appName,
            "id": appId,
            "link": appUrl,
            "icon": icon,
          });
        }
      }
      return apps;
    }
    return [];
  }
}
