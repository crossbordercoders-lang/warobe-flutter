enum Gender {
  male(1, "Male"),
  female(2, "Female");

  final int id;
  final String label;

  const Gender(this.id, this.label);
}
