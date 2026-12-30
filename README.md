# flutter_ahmnouira_pub

A small set of reusable `StatefulWidget` contracts for application components. The package provides typed constructor properties for save actions, dropdowns, password fields, search state, and user IDs. It intentionally does not prescribe a visual design; implement each contract with the UI that fits your application.

## Features

- Shared `AppStf` base class
- Contracts for save, dropdown, password-field, search, and UID widgets
- Public exports through one package entrypoint
- No dependencies beyond Flutter

## Getting started

Add the package to your dependencies:

```yaml
dependencies:
  flutter_ahmnouira_pub: ^0.1.0
```

Import its public API:

```dart
import 'package:flutter_ahmnouira_pub/flutter_ahmnouira_pub.dart';
```

## Usage

These classes are abstract contracts, so your app supplies the concrete widget and state. For example:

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

Import `package:flutter/material.dart` in your app for `State`, `BuildContext`, and Material widgets. The other contracts follow the same pattern: extend the relevant abstract class and implement your own `createState` and `build` methods.

## Additional information

This package is distributed under the MIT license. Contributions and bug reports are welcome through the project issue tracker.
