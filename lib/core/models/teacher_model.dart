class TeacherModel {
  final String name;
  final String email;
  final String role;
  final String phone;

  TeacherModel({
    required this.name,
    required this.email,
    required this.role,
    required this.phone,
  });

  static TeacherModel getDefault() {
    return TeacherModel(
      name: 'Lic. Mario Pérez',
      email: 'mario.perez@escuela.edu.mx',
      role: 'Docente de 2° grado',
      phone: '+52 812 345 6789',
    );
  }
}
