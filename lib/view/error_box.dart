import 'package:biciscoruna/localization/lang_key.dart';
import 'package:biciscoruna/localization/localization_viewmodel.dart';
import 'package:biciscoruna/viewmodel/station_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../error/app_error.dart';

class ErrorBox extends StatelessWidget {
    final AppError error;
    final StationViewModel vm;
    final LocalizationViewModel lang;

    const ErrorBox({
        super.key,
        required this.error,
        required this.vm,
        required this.lang,
    });

    @override
    Widget build(BuildContext context) {
        final colors = Theme.of(context).colorScheme;

        return Card(
            color: colors.errorContainer,
            margin: const EdgeInsets.all(12),
            child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                        Icon(
                            Icons.error_outline,
                            color: colors.onErrorContainer,
                        ),
                        const SizedBox(width: 8),

                        Expanded(
                            child: SelectableText(
                                error.message ?? '',
                                style: TextStyle(color: colors.onErrorContainer),
                            ),
                        ),

                        Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                                IconButton(
                                    tooltip: lang.t(LangKey.copyError),
                                    icon: const Icon(Icons.copy),
                                    color: colors.onErrorContainer,
                                    onPressed: () {
                                        Clipboard.setData(
                                            ClipboardData(text: error.message ?? '')
                                        );

                                        ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(content: Text(lang.t(LangKey.errorCopied)))
                                        );
                                    },
                                ),

                                IconButton(
                                    tooltip: lang.t(LangKey.dismiss),
                                    icon: const Icon(Icons.check),
                                    color: colors.onErrorContainer,
                                    onPressed: () => vm.dismissError(error)
                                )
                            ]
                        )
                    ]
                )
            )
        );
    }
}

