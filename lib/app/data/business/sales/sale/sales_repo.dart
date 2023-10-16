class _SalesRepository {}

class ProductRepoSingleton {
  static _SalesRepository? _instance;
  static _SalesRepository get instance => _instance ??= _SalesRepository();
  static void clearInstance() => _instance = null;
}
