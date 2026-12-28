enum AruPose {
  defaultPose('assets/images/aru_default.png', 'Yuk pelajari intinya pelan-pelan.'),
  math('assets/images/aru_math.png', 'Fokus ke polanya dulu, ya.'),
  science('assets/images/aru_science.png', 'Mari bedah cara kerjanya.'),
  language('assets/images/aru_language.png', 'Perhatikan ide pokok di tiap paragraf.'),
  cs('assets/images/aru_cs.png', 'Pecah logikanya jadi langkah kecil.'),
  economics('assets/images/aru_economics.png', 'Lihat angka yang paling memengaruhi.'),
  art('assets/images/aru_art.png', 'Amati proporsi dan keseimbangannya.'),
  history('assets/images/aru_history.png', 'Kenali alasan di balik peristiwa ini.'),
  hint('assets/images/aru_hint.png', 'Hati-hati tanda minusnya!'),
  complete('assets/images/aru_complete.png', 'Mantap, siap tes pemahamanmu?');

  const AruPose(this.assetPath, this.defaultBubbleText);

  final String assetPath;
  final String defaultBubbleText;

  bool get isHint => this == AruPose.hint;
}
