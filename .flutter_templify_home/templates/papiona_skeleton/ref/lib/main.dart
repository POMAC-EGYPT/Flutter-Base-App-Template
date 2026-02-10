import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'config_app.dart';
import 'core/utils/localization_util.dart';

Future<void> main() async {
  await ConfigApp.init();

  runApp(
    ProviderScope(
      child: EasyLocalization(
        supportedLocales: LocalizationUtil.supportedLocales,
        path: LocalizationUtil.path,
        fallbackLocale: LocalizationUtil.fallbackLocale,
        child: const App(),
      ),
    ),
  );
}
