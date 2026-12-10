import '../core/quantity.dart';

class MeasureUnit {
  const MeasureUnit({
    required this.id,
    required this.one,
    required this.few,
    required this.many,
  });

  final int id;
  final String one;
  final String few;
  final String many;

  String format(int count) => quantity(count, one, few, many);
}
