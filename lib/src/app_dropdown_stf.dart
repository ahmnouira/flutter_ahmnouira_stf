import 'app_stf.dart';

abstract class AppDropdownStf extends AppStf {
  final dynamic item;
  final String user;
  final bool smaller;
  final bool last;
  final void Function(dynamic value)? onSelect;
  final String? value;

  const AppDropdownStf({
    super.key,
    this.item,
    required this.user,
    this.smaller = false,
    this.last = false,
    this.onSelect,
    this.value,
  });
}
