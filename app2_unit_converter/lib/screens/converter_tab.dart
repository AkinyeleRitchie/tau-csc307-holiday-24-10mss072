import 'package:flutter/material.dart';

import '../calc.dart';

class ConverterTab extends StatefulWidget {
  const ConverterTab({super.key});

  @override
  State<ConverterTab> createState() => _ConverterTabState();
}

class _ConverterTabState extends State<ConverterTab>
    with AutomaticKeepAliveClientMixin {
  static const units = {
    'Temperature': ['°C', '°F'],
    'Length': ['m', 'ft', 'cm'],
    'Weight': ['kg', 'lb', 'g'],
  };

  final input = TextEditingController();
  String category = 'Temperature';
  String from = '°C';
  String to = '°F';

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  String? get error {
    if (input.text.isEmpty) return null;
    final value = double.tryParse(input.text);
    if (value == null || !value.isFinite) return 'Enter a valid number';
    if (category != 'Temperature' && value < 0) return 'Cannot be negative';
    return null;
  }

  String get result {
    if (input.text.isEmpty || error != null) return 'Enter a value above';
    final answer = convert(category, double.parse(input.text), from, to);
    return '${input.text} $from = ${answer.toStringAsFixed(2)} $to';
  }

  Widget unitPicker(String value, ValueChanged<String> onChanged) {
    return DropdownButton<String>(
      value: value,
      items: [
        for (final unit in units[category]!)
          DropdownMenuItem(value: unit, child: Text(unit)),
      ],
      onChanged: (unit) => setState(() => onChanged(unit!)),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SegmentedButton<String>(
          showSelectedIcon: false,
          segments: [
            for (final name in units.keys)
              ButtonSegment(
                value: name,
                label: FittedBox(child: Text(name)),
              ),
          ],
          selected: {category},
          onSelectionChanged: (selection) => setState(() {
            category = selection.first;
            from = units[category]![0];
            to = units[category]![1];
          }),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: input,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
            signed: true,
          ),
          decoration: InputDecoration(
            labelText: 'Value',
            border: const OutlineInputBorder(),
            errorText: error,
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            unitPicker(from, (unit) => from = unit),
            IconButton(
              tooltip: 'Swap units',
              icon: const Icon(Icons.swap_horiz),
              onPressed: () => setState(() {
                final old = from;
                from = to;
                to = old;
              }),
            ),
            unitPicker(to, (unit) => to = unit),
          ],
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              result,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
        ),
      ],
    );
  }
}
