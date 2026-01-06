import 'package:flutter/material.dart';

class UiUtils {

    static Icon favouriteIcon(bool selected, {bool isColored = false}) =>
        Icon(favouriteIconData(selected), color: isColored ? favouriteIconColor(selected) : Colors.white);

    static IconData favouriteIconData(bool selected) => selected ? Icons.star : Icons.star_border;
    static Color? favouriteIconColor(bool selected) => selected ? Colors.amber.shade600 : null;

}
