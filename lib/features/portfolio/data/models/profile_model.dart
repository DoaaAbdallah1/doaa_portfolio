class ProfileModel {
  const ProfileModel(
      {required this.name,
      required this.title,
      required this.location,
      required this.email,
      required this.tagline,
      required this.summary,
      required this.highlights});
  final String name, title, location, email, tagline, summary;
  final List<String> highlights;
}
