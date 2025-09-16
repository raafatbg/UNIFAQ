class OnboardingContent {
  final String image;
  final String title;
  final String description;

  OnboardingContent({
    required this.image,
    required this.title,
    required this.description,
  });
}

List<OnboardingContent> contents = [
  OnboardingContent(
    image: 'assets/images/frame0.png',
    title: 'Welcome to Our App',
    description: 'Discover amazing features and functionalities.',
  ),
  OnboardingContent(
    image: 'assets/images/frame1.png',
    title: 'Stay Connected',
    description: 'Connect with friends and family easily.',
  ),
  OnboardingContent(
    image: 'assets/images/frame2.png',
    title: 'Explore New Horizons',
    description: 'Find new opportunities and experiences.',
  ),
];
