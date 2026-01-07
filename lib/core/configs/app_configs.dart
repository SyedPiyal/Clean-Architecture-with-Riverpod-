
class AppConfig {
  static final String _env = const String.fromEnvironment(
    'ENV',
    defaultValue: 'test',
  );

  static String get baseUrl {
    switch (_env.toLowerCase()) {
      case 'dev':
        return "https://dev.banglalink.com/api/";
      case 'prod':
        return "https://api.banglalink.com/";
      case 'test':
      default:
        return "https://test.banglalink.net/SfaAppApi/api/";
    }
  }
}


//class AppConfig {
//   // Read environment from Dart define, fallback to test
//   static final Environment _env = _parseEnv(
//     const String.fromEnvironment('ENV', defaultValue: 'test'),
//   );
//
//   // Convert string to enum
//   static Environment _parseEnv(String env) {
//     switch (env.toLowerCase()) {
//       case 'dev':
//         return Environment.dev;
//       case 'prod':
//         return Environment.prod;
//       case 'test':
//       default:
//         return Environment.test;
//     }
//   }
//
//   // Base URL for current environment
//   static String get baseUrl {
//     switch (_env) {
//       case Environment.dev:
//         return "https://dev.banglalink.com/api/";
//       case Environment.test:
//         return "https://test.banglalink.net/SfaAppApi/api/";
//       case Environment.prod:
//         return "https://api.banglalink.com/";
//     }
//   }
//
//   // Optional: expose current environment
//   static Environment get environment => _env;
// }


// class AppConfig {
//   static const Environment _env = Environment.test;
//
//   static String get baseUrl {
//     switch (_env) {
//       case Environment.dev:
//         return "https://dev.example.com/api/";
//       case Environment.test:
//         return "https://sfa.banglalink.net/SfaAppApi/api/";
//       case Environment.prod:
//         return "https://api.example.com/";
//     }
//   }
// }
