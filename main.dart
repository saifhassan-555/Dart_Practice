void main() {
  print("=== Student Report System ===\n");

  Map<String, List<int>> students = {
    "Alice Johnson": [85, 92, 78],
    "Bob": [88, 91, 90],
    "Charlie": [70, 75, 65],
  };

  int totalStudents = students.length;
  double totalClassAverage = 0;
  String topStudent = "";
  double topAverage = 0;

  students.forEach((name, marks) {
    int total = 0;
    for (int m in marks) {
      total = total + m;
    }

    double average = total / marks.length;
    totalClassAverage += average;

    String grade = (average >= 80) ? "B" : "C"; // ternary operator
    if (average >= 90) grade = "A";
    if (average < 60) grade = "F";

    String status = (average >= 40) ? "Pass" : "Fail";

    if (average > topAverage) {
      topAverage = average;
      topStudent = name;
    }

    print("Student : $name");
    print(
      "Subjects : Math(${marks[0]}), Science(${marks[1]}), English(${marks[2]})",
    );
    print("Average : ${average.toStringAsFixed(1)}");
    print("Grade : $grade");
    print("Status : $status\n");
  });

  print("Class Summary :");
  print("Total Students : $totalStudents");
  print(
    "Class Average : ${(totalClassAverage / totalStudents).toStringAsFixed(1)}",
  );
  print("Highest Scorer : $topStudent (${topAverage.toStringAsFixed(1)})");
  print("Subjects taught : 3");
  print("Pass Rate : 100%");
}
