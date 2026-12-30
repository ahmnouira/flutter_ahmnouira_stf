import 'app_stf.dart';

abstract class AppSearchStf extends AppStf {
  final String? search;
  final bool page;
  final bool fromTop;
  const AppSearchStf({
    super.key,
    this.search,
    this.page = false,
    this.fromTop = false,
  });

  const AppSearchStf.page({
    super.key,
    this.search,
    this.page = true,
    this.fromTop = false,
  });
}
