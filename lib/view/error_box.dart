import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ErrorBox extends StatelessWidget {
    final String error;

    const ErrorBox({
        super.key,
        required this.error,
    });

    @override
    Widget build(BuildContext context) {
        return Card(
            color: Theme.of(context).colorScheme.errorContainer,
            margin: const EdgeInsets.all(12),
            child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        Icon(
                            Icons.error_outline,
                            color: Theme.of(context).colorScheme.onErrorContainer
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                            child: SelectableText(
                                error,
                                style: TextStyle(color: Theme.of(context).colorScheme.onErrorContainer)
                            )
                        ),
                        IconButton(
                            tooltip: 'Copy error',
                            icon: const Icon(Icons.copy),
                            color: Theme.of(context).colorScheme.onErrorContainer,
                            onPressed: () {
                                Clipboard.setData(ClipboardData(text: error));
                                ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Error copied to clipboard'))
                                );
                            }
                        )
                    ]
                )
            )
        );
    }
}
