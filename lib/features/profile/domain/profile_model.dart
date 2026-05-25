class ProfileModel {
  final String name;
  final String bio;
  final String avatarUrl;
  final int posts;
  final String followers;
  final int following;

  const ProfileModel({
    required this.name,
    required this.bio,
    required this.avatarUrl,
    required this.posts,
    required this.followers,
    required this.following,
  });
}