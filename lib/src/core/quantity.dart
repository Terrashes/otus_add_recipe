String quantity(int count, String one, String few, String many) {
  final word = switch ((count % 100, count % 10)) {
    (>= 11 && <= 14, _) => many,
    (_, 1) => one,
    (_, >= 2 && <= 4) => few,
    _ => many,
  };
  return '$count $word';
}
