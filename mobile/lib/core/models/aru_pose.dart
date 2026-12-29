enum AruPose {
  defaultPose('assets/images/Sean (1).jpeg', 'Yuk pelajari intinya pelan-pelan.'),
  math('assets/images/Sean (2).jpeg', 'Fokus ke polanya dulu, ya.'),
  science('assets/images/Sean (3).jpeg', 'Mari bedah cara kerjanya.'),
  language('assets/images/Sean (4).jpeg', 'Perhatikan ide pokok di tiap paragraf.'),
  cs('assets/images/Sean (5).jpeg', 'Pecah logikanya jadi langkah kecil.'),
  economics('assets/images/Sean (6).jpeg', 'Lihat angka yang paling memengaruhi.'),
  art('assets/images/Sean (7).jpeg', 'Amati proporsi dan keseimbangannya.'),
  history('assets/images/Sean (8).jpeg', 'Kenali alasan di balik peristiwa ini.'),
  hint('assets/images/Sean (9).jpeg', 'Hati-hati tanda minusnya!'),
  complete('assets/images/Sean (10).jpeg', 'Mantap, siap tes pemahamanmu?');

  const AruPose(this.assetPath, this.defaultBubbleText);

  final String assetPath;
  final String defaultBubbleText;

  bool get isHint => this == AruPose.hint;
}
