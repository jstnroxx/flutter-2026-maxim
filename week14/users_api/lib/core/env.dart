abstract final class Env {
  static const host = String.fromEnvironment(
    'API_HOST',
    defaultValue: 'jsonplaceholder.typicode.com',
  );

  static const useFakes = bool.fromEnvironment('USE_FAKES');
  static const name = String.fromEnvironment('ENV', defaultValue: 'local');
}

// env/prod.json  (gitignored only if it ever holds a key)
// { "API_HOST": "jsonplaceholder.typicode.com", "ENV": "prod" }