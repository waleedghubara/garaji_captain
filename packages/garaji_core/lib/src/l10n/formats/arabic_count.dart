class ArabicCount {
  const ArabicCount._();

  static String of(int n, String one, String two, String few) => switch (n) {
        1 => one,
        2 => two,
        >= 3 && <= 10 => '$n $few',
        _ => '$n $one',
      };
}
