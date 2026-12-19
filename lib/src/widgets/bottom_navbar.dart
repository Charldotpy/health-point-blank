import 'package:material_ui/material_ui.dart';

import '../models/navbar_button.dart';

const _colour = Colors.green;

class BottomNavbar extends StatelessWidget {
  const BottomNavbar({
    super.key,
    required this.btns,
    required this.currIdx,
    required this.onTap,
    this.height = 64.0,
  });

  final List<NavbarButton> btns;
  final int currIdx;
  final ValueChanged<int> onTap;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final items = <Widget>[];
    for (final (i, btn) in btns.indexed) {
      final selected = i == currIdx;
      final fill = selected ? _colour : _colour.withValues(alpha: 0);
      final colour = selected ? Colors.white : _colour;

      items.add(
        Expanded(
          child: InkWell(
            onTap: () => onTap(i),
            child: AnimatedContainer(
              height: height,
              duration: const Duration(milliseconds: 250),
              curve: Curves.easeOut,
              color: fill,
              child: TweenAnimationBuilder<Color?>(
                tween: ColorTween(end: colour),
                duration: const Duration(milliseconds: 250),
                builder: (context, colour, _) => Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(btn.icon, size: 26, color: colour),
                    const SizedBox(height: 4),
                    Text(
                      btn.label,
                      style: TextStyle(
                        color: colour,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Material(
      color:
          theme.bottomNavigationBarTheme.backgroundColor ??
          theme.colorScheme.surface,
      child: SafeArea(top: false, child: Row(children: items)),
    );
  }
}
