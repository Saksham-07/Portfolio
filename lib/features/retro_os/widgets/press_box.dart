import 'package:flutter/material.dart';

/// Pixel display face for OS chrome (window titles, START, the boot logo).
const pixelFont = 'Silkscreen';

/// Brutalist button surface: lifts on hover, sinks into its hard shadow when pressed.
class PressBox extends StatefulWidget {
  const PressBox({
    super.key,
    required this.onTap,
    required this.color,
    required this.child,
    this.label,
    this.padding = EdgeInsets.zero,
    this.border = 3,
    this.depth = 4,
    this.sunk = false,
  });
  final VoidCallback onTap;
  final Color color;
  final Widget child;
  final String? label; // for screen readers, when the child is only an icon
  final EdgeInsets padding;
  final double border, depth;
  final bool sunk; // drawn pressed in (open menu, active tab)

  @override
  State<PressBox> createState() => _PressBoxState();
}

class _PressBoxState extends State<PressBox> {
  bool _hover = false, _down = false;

  @override
  Widget build(BuildContext context) {
    final d = widget.depth;
    final shift = _down || widget.sunk ? d * 0.75 : (_hover ? -2.0 : 0.0);
    return Semantics(
      button: true,
      label: widget.label,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTapDown: (_) => setState(() => _down = true),
          onTapUp: (_) => setState(() => _down = false),
          onTapCancel: () => setState(() => _down = false),
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 90),
            transform: Matrix4.translationValues(shift, shift, 0),
            padding: widget.padding,
            decoration: BoxDecoration(
              color: _hover ? Color.lerp(widget.color, Colors.white, 0.25) : widget.color,
              border: Border.all(color: Colors.black, width: widget.border),
              boxShadow: [BoxShadow(color: Colors.black, offset: Offset(d - shift, d - shift))],
            ),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
