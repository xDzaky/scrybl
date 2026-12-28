enum AruPose {
  defaultPose('assets/images/aru1.jpeg', 'Yuk pelajari intinya pelan-pelan.'),
  math('assets/images/aru2.jpeg', 'Fokus ke polanya dulu, ya.'),
  science('assets/images/aru3.jpeg', 'Mari bedah cara kerjanya.'),
  language('assets/images/aru4.jpeg', 'Perhatikan ide pokok di tiap paragraf.'),
  cs('assets/images/aru5.jpeg', 'Pecah logikanya jadi langkah kecil.'),
  economics('assets/images/aru6.jpeg', 'Lihat angka yang paling memengaruhi.'),
  art('assets/images/aru7.jpeg', 'Amati proporsi dan keseimbangannya.'),
  history('assets/images/aru8.jpeg', 'Kenali alasan di balik peristiwa ini.'),
  hint('assets/images/aru9.jpeg', 'Hati-hati tanda minusnya!'),
  complete('assets/images/aru10.jpeg', 'Mantap, siap tes pemahamanmu?');

  const AruPose(this.assetPath, this.defaultBubbleText);

  final String assetPath;
  final String defaultBubbleText;

  bool get isHint => this == AruPose.hint;
}
