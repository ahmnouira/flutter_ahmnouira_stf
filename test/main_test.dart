import 'package:flutter/material.dart';
import 'package:flutter_ahmnouira_pub/flutter_ahmnouira_pub.dart';
import 'package:flutter_test/flutter_test.dart';

class _TestSaveWidget extends AppSaveSft {
  const _TestSaveWidget({required super.onSave});

  @override
  State<_TestSaveWidget> createState() => _TestSaveWidgetState();
}

class _TestSaveWidgetState extends State<_TestSaveWidget> {
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

void main() {
  testWidgets('AppSaveSft exposes its callback to subclasses', (tester) async {
    var saveRequested = false;
    await tester.pumpWidget(
      MaterialApp(home: _TestSaveWidget(onSave: () => saveRequested = true)),
    );

    final widget = tester.widget<_TestSaveWidget>(find.byType(_TestSaveWidget));
    widget.onSave?.call();

    expect(saveRequested, isTrue);
  });
}
