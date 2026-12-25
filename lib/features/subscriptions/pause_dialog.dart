import 'package:flutter/material.dart';

import '../../core/day.dart';
import '../../core/format.dart';

/// When a paused subscription starts again. Null means when you say so.
typedef PauseChoice = ({Day? resumeOn});

/// Returns null if the dialog was closed without pausing.
Future<PauseChoice?> showPauseDialog(
  BuildContext context,
  String name,
  Day today,
) => showDialog<PauseChoice>(
  context: context,
  builder: (_) => _PauseDialog(name, today),
);

class _PauseDialog extends StatefulWidget {
  const _PauseDialog(this.name, this.today);

  final String name;
  final Day today;

  @override
  State<_PauseDialog> createState() => _PauseDialogState();
}

class _PauseDialogState extends State<_PauseDialog> {
  Day? _resumeOn;

  Future<void> _pickDate() async {
    final tomorrow = widget.today.addDays(1);
    final picked = await showDatePicker(
      context: context,
      initialDate: (_resumeOn ?? tomorrow).local,
      firstDate: tomorrow.local,
      lastDate: DateTime(widget.today.year + 5, 12, 31),
    );
    if (picked != null && mounted) {
      setState(() => _resumeOn = Day.of(picked));
    }
  }

  @override
  Widget build(BuildContext context) {
    final resumeOn = _resumeOn;
    return AlertDialog(
      scrollable: true,
      title: Text('Pause ${widget.name}?'),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'While it is paused, nothing is logged and it is not in your '
            'totals.',
          ),
          const SizedBox(height: 12),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Resume on'),
            subtitle: Text(
              resumeOn == null ? 'When I resume it' : formatDay(resumeOn),
            ),
            trailing: resumeOn == null
                ? const Icon(Icons.calendar_today_outlined)
                : IconButton(
                    tooltip: 'Remove the date',
                    icon: const Icon(Icons.close),
                    onPressed: () => setState(() => _resumeOn = null),
                  ),
            onTap: _pickDate,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Go back'),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, (resumeOn: resumeOn)),
          child: const Text('Pause'),
        ),
      ],
    );
  }
}
