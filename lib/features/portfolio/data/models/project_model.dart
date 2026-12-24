class ProjectModel {
  const ProjectModel(this.title, this.category, this.description, this.features,
      this.tech, this.github,
      {this.image, this.demoUrl, this.storeUrl});
  final String title, category, description, github;
  final List<String> features, tech;
  final String? image; // asset path or https URL
  final String? demoUrl; // video or live demo link
  final String? storeUrl; // Google Play or App Store page

  static bool _isStore(String? url) =>
      url != null &&
      (url.contains('play.google.com') || url.contains('apps.apple.com'));

  /// Store link. A store link written in demoUrl counts too.
  String? get store => storeUrl ?? (_isStore(demoUrl) ? demoUrl : null);

  /// Demo video link, never a store page.
  String? get video => _isStore(demoUrl) ? null : demoUrl;

  String get storeName =>
      (store?.contains('apple.com') ?? false) ? 'App Store' : 'Google Play';
}
