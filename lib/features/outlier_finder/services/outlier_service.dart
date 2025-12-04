import 'package:ilare_task/features/outlier_finder/domain/entities/outlier_result.dart';
import 'package:ilare_task/features/outlier_finder/domain/outlier_finder_algorithm.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class OutlierService {
  final OutlierFinderAlgorithm _algorithm;

  OutlierService(this._algorithm);

  OutlierResult findOutlierFromInput(String input) {
    try {
      if (input.trim().isEmpty) {
        return OutlierFailure('Input nie może być pusty.');
      }
      final numbers = input.split(',').map((e) => int.parse(e.trim())).toList();
      final outlier = _algorithm.findOutlier(numbers: numbers);
      return OutlierSuccess(outlier);
    } on FormatException {
      return OutlierFailure('Nieprawidłowy format');
    } on ArgumentError catch (e) {
      return OutlierFailure(e.message);
    } catch (e) {
      return OutlierFailure('Nieoczekiwany błąd: ${e.toString()}');
    }
  }
}
