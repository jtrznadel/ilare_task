import 'package:ilare_task/features/outlier_finder/domain/outlier_finder_algorithm.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: OutlierFinderAlgorithm)
class OutlierFinderAlgorithmImpl implements OutlierFinderAlgorithm {
  //rozwiazanie z wykorzystaniem bardziej jawnych metod
  @override
  int findOutlier({required List<int> numbers}) {
    if (numbers.length < 3) {
      throw ArgumentError('Wymagane jest co najmniej 3 liczby.');
    }
    Set<int> odd = {};
    Set<int> even = {};
    for (int number in numbers) {
      if (number.isEven) {
        //mozna oczywiscie uzyc number % 2 == 0
        even.add(number);
      } else {
        odd.add(number);
      }
      //chcemy przerwac petle jak znajdziemy juz wartosc odstajaca
      if (even.length > 1 && odd.isNotEmpty ||
          odd.length > 1 && even.isNotEmpty) {
        break;
      }
    }
    //nie powinno byc takiej mozliwosci pniewaz z tresci zadania wynika ze zawsze bedzie jedna wartosc odstajaca ale w razie w
    if (even.length > 1 && odd.length > 1) {
      throw Exception('Brak wartości odstającej.');
    }
    //sprawdzamy ktora z kolekcji ma wiecej elementow (czyli nie jest wartoscia odstajaca), zwracamy pierwsza wartosc z drugiej kolekcji bo powinna być tylko jedna
    if (even.length > odd.length) {
      return odd.isNotEmpty
          ? odd.first
          : throw Exception('Brak wartości odstającej.');
    } else {
      return even.isNotEmpty
          ? even.first
          : throw Exception('Brak wartości odstającej.');
    }
  }

  //alternatywne rozwiazanie z wykorzystaniem popularnych metod na kolekcjach
  // @override
  // int findOutlier({required List<int> numbers}) {
  //   if (numbers.length < 3) {
  //     throw ArgumentError('Wymagane jest co najmniej 3 liczby.');
  //   }
  //   final isOddOutlier =
  //       numbers.take(3).where((number) => number.isEven).length >= 2;
  //   return numbers.firstWhere(
  //     (number) => isOddOutlier ? number.isOdd : number.isEven,
  //     orElse: () => throw Exception('Brak wartości odstającej.'),
  //   );
  // }
}
