import 'package:flutter/material.dart';

class UiUtils {

    static Icon favouriteIcon(bool selected, {bool isColored = false}) =>
        Icon(favouriteIconData(selected), color: isColored ? favouriteIconColor(selected) : Colors.white);

    /// Returns a filled star icon when [selected] is true, or a star border when it's false.
    static IconData favouriteIconData(bool selected) => selected ? Icons.star : Icons.star_border;

    /// Returns a 600 shade of amber when [selected] is true, or null when it's false.
    static Color? favouriteIconColor(bool selected) => selected ? Colors.amber.shade600 : null;

}
