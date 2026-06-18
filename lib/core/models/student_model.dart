class Student {
  final String id;
  final String name;
  final String school;
  final String grade;
  final String lastAccess;
  final String asset;
  final Map<String, double> progress;

  Student({
    required this.id,
    required this.name,
    required this.school,
    required this.grade,
    required this.lastAccess,
    required this.asset,
    required this.progress,
  });
}
