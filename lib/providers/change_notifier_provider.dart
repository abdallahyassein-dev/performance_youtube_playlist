// providers/change_notifier_provider.dart
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

// Provider Implementation (Simple)
class ChangeNotifierProvider<T extends ChangeNotifier> extends StatefulWidget {
  final T Function(BuildContext context) create;
  final Widget child;

  const ChangeNotifierProvider({
    Key? key,
    required this.create,
    required this.child,
  }) : super(key: key);

  @override
  _ChangeNotifierProviderState<T> createState() =>
      _ChangeNotifierProviderState<T>();
}

class _ChangeNotifierProviderState<T extends ChangeNotifier>
    extends State<ChangeNotifierProvider<T>> {
  late T _notifier;

  @override
  void initState() {
    super.initState();
    _notifier = widget.create(context);
  }

  @override
  void dispose() {
    _notifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _InheritedNotifier<T>(notifier: _notifier, child: widget.child);
  }
}

class _InheritedNotifier<T extends ChangeNotifier>
    extends InheritedNotifier<T> {
  const _InheritedNotifier({
    Key? key,
    required T notifier,
    required Widget child,
  }) : super(key: key, notifier: notifier, child: child);
}

class Consumer<T extends ChangeNotifier> extends StatelessWidget {
  final Widget Function(BuildContext context, T value, Widget? child) builder;
  final Widget? child;

  const Consumer({Key? key, required this.builder, this.child})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final notifier = context
        .dependOnInheritedWidgetOfExactType<_InheritedNotifier<T>>()
        ?.notifier;
    if (notifier == null) {
      throw Exception('No provider found for type $T');
    }
    return builder(context, notifier, child);
  }
}
