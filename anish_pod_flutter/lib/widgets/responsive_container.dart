// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// Constrains page content to a comfortable reading/discovery width on larger
/// viewports while remaining edge-to-edge mobile-first on phones.
class ResponsiveContainer extends StatelessWidget {
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = 960,
    this.shrinkWrapHeight = false,
  });

  final Widget child;
  final double maxWidth;
  final bool shrinkWrapHeight;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      heightFactor: shrinkWrapHeight ? 1.0 : null,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}

/// Renders a responsive 1-column mobile / 2-column tablet+ grid of widgets
/// without needing fixed-height SliverGridDelegate assumptions.
class ResponsiveEventGrid extends StatelessWidget {
  const ResponsiveEventGrid({
    super.key,
    required this.children,
    this.spacing = 14,
  });

  final List<Widget> children;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 680 ? 2 : 1;
        if (columns == 1) {
          return Column(
            children: [
              for (var i = 0; i < children.length; i++) ...[
                children[i],
                if (i < children.length - 1) SizedBox(height: spacing),
              ],
            ],
          );
        }

        final rows = <Widget>[];
        for (var i = 0; i < children.length; i += 2) {
          final first = children[i];
          final second = i + 1 < children.length ? children[i + 1] : null;
          rows.add(
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: first),
                SizedBox(width: spacing),
                Expanded(child: second ?? const SizedBox.shrink()),
              ],
            ),
          );
          if (i + 2 < children.length) {
            rows.add(SizedBox(height: spacing));
          }
        }
        return Column(children: rows);
      },
    );
  }
}
