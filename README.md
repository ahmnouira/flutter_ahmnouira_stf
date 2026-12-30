# flutter_ahmnouira_stf

`flutter_ahmnouira_stf` provides abstract `StatefulWidget` contracts for common application components. It defines constructor properties and callback shapes, but deliberately does not impose a component design. Extend a contract and implement the UI and state that fit your app.

## Contracts

| Contract              | Properties                                                                                   |
| --------------------- | -------------------------------------------------------------------------------------------- |
| `AppStf`              | Shared `StatefulWidget` base class                                                           |
| `AppSaveSft`          | Optional `onSave` callback                                                                   |
| `AppDropdownStf`      | `item`, required `user`, `smaller`, `last`, optional `onSelect`, and optional string `value` |
| `AppPasswordFieldStf` | Required `onChange`, `showLabel`, `placeholder`, `label`, and initial `value`                |
| `AppSearchStf`        | Initial `search`, `page`, and `fromTop`; `AppSearchStf.page` defaults `page` to `true`       |
| `AppUidSft`           | Required `uid`                                                                               |

The contracts are abstract. They do not provide concrete controls, persistence, validation, search behavior, or user-interface styling. Callback ownership and state handling remain with your implementation.

## Getting started

Add the package to your Flutter app:

```yaml
dependencies:
  flutter_ahmnouira_stf: ^0.2.0
```

Import the public API and Flutter widgets:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_ahmnouira_stf/flutter_ahmnouira_stf.dart';
```

## Implementing a contract

Subclass a contract and provide a state object with your UI. For example:

```dart
class SaveButton extends AppSaveSft {
  const SaveButton({super.key, required super.onSave});

  @override
  State<SaveButton> createState() => _SaveButtonState();
}

class _SaveButtonState extends State<SaveButton> {
  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: widget.onSave,
      child: const Text('Save'),
    );
  }
}
```

A complete runnable example for save, dropdown, password, search, and UID contracts is in [`example/`](example/).

## License

MIT. See [`LICENSE`](LICENSE).
