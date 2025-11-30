

class SequenceChecker {

  static bool checkSequence(
      List<String> userSequence,
      List<String> correctSequence,
      ) {
    if (userSequence.length != correctSequence.length) {
      return false;
    }

    for (int i = 0; i < userSequence.length; i++) {
      if (userSequence[i] != correctSequence[i]) {
        return false;
      }
    }
    return true;
  }


  static Map<int, bool> checkAllSequences(
      Map<int, List<String>> userSequences,
      Map<int, List<String>> correctSequences,
      ) {
    Map<int, bool> results = {};

    userSequences.forEach((key, value) {
      results[key] = checkSequence(
        value,
        correctSequences[key] ?? [],
      );
    });

    return results;
  }


  static bool areAllCorrect(Map<int, bool> results) {
    return results.values.every((isCorrect) => isCorrect);
  }
}