import 'package:flutter/cupertino.dart';

/// The icon and background for an OpenWeather condition.
({IconData icon, List<Color> colors}) weatherVisuals(
  int conditionId,
  bool isDay,
) {
  final (icon, top, bottom) = switch (conditionId) {
    800 => (
      isDay ? CupertinoIcons.sun_max_fill : CupertinoIcons.moon_stars_fill,
      const Color(0xFF14549F),
      const Color(0xFF347CB7),
    ),
    801 => (
      isDay ? CupertinoIcons.cloud_sun_fill : CupertinoIcons.cloud_moon_fill,
      const Color(0xFF466079),
      const Color(0xFF617B96),
    ),
    >= 802 && <= 804 => (
      CupertinoIcons.cloud_fill,
      const Color(0xFF465668),
      const Color(0xFF63758A),
    ),
    >= 200 && < 300 => (
      CupertinoIcons.cloud_bolt_fill,
      const Color(0xFF352E53),
      const Color(0xFF555070),
    ),
    >= 300 && < 400 => (
      CupertinoIcons.cloud_drizzle_fill,
      const Color(0xFF294B62),
      const Color(0xFF426F87),
    ),
    >= 500 && < 600 => (
      CupertinoIcons.cloud_rain_fill,
      const Color(0xFF24445D),
      const Color(0xFF395C76),
    ),
    >= 600 && < 700 => (
      CupertinoIcons.cloud_snow_fill,
      const Color(0xFF456281),
      const Color(0xFF607C97),
    ),
    >= 700 && < 800 => (
      CupertinoIcons.cloud_fog_fill,
      const Color(0xFF505A60),
      const Color(0xFF68767B),
    ),
    _ => (
      CupertinoIcons.cloud_fill,
      const Color(0xFF3C4A5A),
      const Color(0xFF576B82),
    ),
  };

  final colors = isDay
      ? [top, bottom]
      : [
          Color.lerp(top, const Color(0xFF090E25), 0.8)!,
          Color.lerp(bottom, const Color(0xFF192849), 0.7)!,
        ];
  return (icon: icon, colors: colors);
}
