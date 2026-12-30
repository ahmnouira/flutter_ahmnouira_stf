import 'package:flutter/material.dart';
import 'package:flutter_ahmnouira_stf/flutter_ahmnouira_stf.dart';

void main() => runApp(const ContractExampleApp());

class ContractExampleApp extends StatelessWidget {
  const ContractExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Widget contract example',
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const ContractExamplePage(),
    );
  }
}

class ContractExamplePage extends StatefulWidget {
  const ContractExamplePage({super.key});

  @override
  State<ContractExamplePage> createState() => _ContractExamplePageState();
}

class _ContractExamplePageState extends State<ContractExamplePage> {
  String _password = '';
  String _role = 'Member';
  String _search = '';
  String _message = 'Make a selection or enter a password.';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contract example')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const _UserBadge(uid: 'demo-user-01'),
          const SizedBox(height: 16),
          _PasswordInput(
            value: _password,
            onChange: (value) => setState(() => _password = value),
          ),
          const SizedBox(height: 16),
          _RoleDropdown(
            value: _role,
            onSelect: (value) => setState(() => _role = value ?? _role),
          ),
          const SizedBox(height: 16),
          _SearchInput(
            search: _search,
            onChanged: (value) => setState(() => _search = value),
          ),
          const SizedBox(height: 16),
          _SaveAction(
            onSave: () => setState(
              () => _message = 'Saved role "$_role"; search "$_search".',
            ),
          ),
          const SizedBox(height: 12),
          Text(_message),
        ],
      ),
    );
  }
}

class _UserBadge extends AppUidSft {
  const _UserBadge({required super.uid});

  @override
  State<_UserBadge> createState() => _UserBadgeState();
}

class _UserBadgeState extends State<_UserBadge> {
  @override
  Widget build(BuildContext context) => Text('UID contract: ${widget.uid}');
}

class _PasswordInput extends AppPasswordFieldStf {
  const _PasswordInput({required super.onChange, super.value})
    : super(label: 'Password');

  @override
  State<_PasswordInput> createState() => _PasswordInputState();
}

class _PasswordInputState extends State<_PasswordInput> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: widget.value,
      obscureText: true,
      decoration: InputDecoration(
        labelText: widget.showLabel ? widget.label : null,
        hintText: widget.placeholder,
      ),
      onChanged: widget.onChange,
    );
  }
}

class _RoleDropdown extends AppDropdownStf {
  const _RoleDropdown({required super.value, required super.onSelect})
    : super(user: 'demo-user-01');

  @override
  State<_RoleDropdown> createState() => _RoleDropdownState();
}

class _RoleDropdownState extends State<_RoleDropdown> {
  static const _roles = ['Member', 'Editor', 'Admin'];

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: widget.value,
      decoration: InputDecoration(labelText: 'Role for ${widget.user}'),
      items: [
        for (final role in _roles)
          DropdownMenuItem(value: role, child: Text(role)),
      ],
      onChanged: widget.onSelect == null
          ? null
          : (value) => widget.onSelect?.call(value),
    );
  }
}

class _SearchInput extends AppSearchStf {
  const _SearchInput({required this.onChanged, super.search})
    : super.page(fromTop: true);

  final ValueChanged<String> onChanged;

  @override
  State<_SearchInput> createState() => _SearchInputState();
}

class _SearchInputState extends State<_SearchInput> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: widget.search,
      decoration: InputDecoration(
        labelText: widget.page ? 'Page search' : 'Search',
        prefixIcon: const Icon(Icons.search),
      ),
      onChanged: widget.onChanged,
    );
  }
}

class _SaveAction extends AppSaveSft {
  const _SaveAction({required super.onSave});

  @override
  State<_SaveAction> createState() => _SaveActionState();
}

class _SaveActionState extends State<_SaveAction> {
  @override
  Widget build(BuildContext context) {
    return FilledButton(onPressed: widget.onSave, child: const Text('Save'));
  }
}
