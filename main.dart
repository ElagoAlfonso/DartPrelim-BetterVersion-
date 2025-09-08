import 'dart:io';

void main() {
  const double passingGrade = 60.0;

  // Get the student information like name and student number. after getting the student number, it will print Hello with the name and the student number
  stdout.write("Enter your full name: ");
  String? name = stdin.readLineSync();

  stdout.write("Enter your Student number: ");
  String? idNum = stdin.readLineSync();

  print("\nHello, $name (ID: $idNum)\n");

  // This function will read if you input a valid score and it will try-catch if there is a error on the input of the user.
  double readScore(String score) {
    while (true) {
      stdout.write("Enter $score Score (0-100): ");
      String? input = stdin.readLineSync();

      try {
        double value = double.parse(input ?? "");
        if (value >= 0 && value <= 100) {
          return value;
        } else {
          print("Error: $score must be between 0 and 100.");
        }
      } catch (e) {
        print("Error: Invalid input. Please enter a number.");
      }
    }
  }

  // The user will input each of his or her score in the assigned storage.
  double assignment = readScore("Assignment");
  double midterm = readScore("Midterm Exam");
  double finalExam = readScore("Final Exam");

  // The code will weight the scores with the assigned computation to get the weighted score of each storage.
  double weightedAssignment = assignment * 0.2;
  double weightedMidterm = midterm * 0.3;
  double weightedFinal = finalExam * 0.5;

  // To get the final grade, the code will add all weighted scores of each storage to get the final grade.
  double finalGrade = weightedAssignment + weightedMidterm + weightedFinal;

  // It will display the result of how many percentage each scores is and what score you get.
  print("\n--- Results ---");
  print("Assignment (20%): $weightedAssignment");
  print("Midterm (30%):   $weightedMidterm");
  print("Final Exam (50%): $weightedFinal");
  print("Final Grade: $finalGrade");

  // This final part of the code will tell the user if his or her score passed, and if not it will tell the user to that you failed and keep trying.
  if (finalGrade >= 90) {
    print("🎉 Excellent! You passed with flying colors.");
  } else if (finalGrade >= passingGrade) {
    print("You passed!");
  } else {
    print("You failed. Keep trying!");
  }
}
