class Cupcoffe {
  static int cupsCount = 0;
  static String Massage = '';

  static void addcup() {
    if (cupsCount != 5) cupsCount++;
  }

  static void minuscupp() {
    if (cupsCount != 0) cupsCount--;
  }

  static void resetcup() {
    cupsCount = 0;
  }

  static String motivmassage() {
    if (cupsCount == 0) {
      return Massage = 'Start your first cup!';
    } else if (cupsCount < 3) {
      return Massage = "Keep going 💪";
    } else if (cupsCount <= 4) {
      return Massage = "Almost there! 🔥";
    } else {
      return Massage = " Daily Goal Reached! 🎉";
    }
  }
}
