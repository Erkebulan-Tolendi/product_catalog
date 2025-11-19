import 'package:flutter/material.dart';

extension LocaleX on Locale {
  R when<R>({required R Function() kk, required R Function() ru, required R Function() en}) =>
      switch (languageCode) {
        'kk' => kk(),
        'ru' => ru(),
        'en' => en(),
        _ => ru(),
      };

  R whenByValue<R>({required R kk, required R ru, required R en}) => switch (languageCode) {
    'kk' => kk,
    'ru' => ru,
    'en' => en,
    _ => ru,
  };
}
