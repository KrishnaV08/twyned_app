mixin Config {
  //development
  // static const String baseUrl =
  //     '';

  static const String baseUrl = '';
  // static const String baseUrl = 'https://f3845210dc1e.ngrok-free.app/api/';
  static const String imageUrlAvg =
      ''; // three image qualities available: small, average & best.
  static const String imageUrlBest =
      '';
  static const String imageUrlSmall =
      '';
  static const String videoUrl =
      '';
  static const String audioUrl =
      '';

  static const String placeAPI = "";

  static const String socket = '';
  // static const String socket = 'wss://f3845210dc1e.ngrok-free.app';

  // staging
  // static const String baseUrl = '';
  // static const String imageUrl =
  //     '';

  //production
  // static const String baseUrl = '';
  // static const String imageUrl =
  //     '';
}

enum LoadingStatus {
  loading,
  completed,
  error,
}

enum Unit {
  Kgs,
  Lbs,
}

// Enum to represent social identifiers
enum SocialIdentifier { facebook, apple, google }

// Function to get the social identifier code
int getSocialIdentifier(SocialIdentifier socialIdentifier) {
  int code;
  switch (socialIdentifier) {
    case SocialIdentifier.facebook:
      code = 1; // Facebook identifier code
      break;
    case SocialIdentifier.apple:
      code = 2; // Apple identifier code
      break;
    case SocialIdentifier.google:
      code = 3; // Google identifier code
      break;
  }
  return code;
}

String timeZone = '';