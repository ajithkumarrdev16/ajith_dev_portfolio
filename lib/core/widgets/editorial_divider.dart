import 'package:flutter/material.dart';

import '../extensions/context_extensions.dart';

/// Thin 1px editorial hairline divider.
class EditorialDivider extends StatelessWidget {
  const EditorialDivider({
    super.key,
    this.verticalPadding = 0,
  });

  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: verticalPadding),
      child: Divider(
        height: 1,
        thickness: 1,
        color: context.palette.border,
      ),
    );
  }
}
