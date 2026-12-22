
import 'package:flutter/material.dart';

class CommonSearchBar extends StatefulWidget {
  final TextEditingController? controller;
  final String? hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onClear;
  final IconData? prefixIcon;

  const CommonSearchBar({
    super.key,
    this.controller,
    this.hintText,
    this.onChanged,
    this.onClear,
    this.prefixIcon = Icons.search_rounded,
  });

  @override
  State<CommonSearchBar> createState() => _CommonSearchBarState();
}

class _CommonSearchBarState extends State<CommonSearchBar> {
  late TextEditingController _controller;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _hasText = _controller.text.isNotEmpty;
    _controller.addListener(_updateClearButton);
  }

  @override
  void didUpdateWidget(covariant CommonSearchBar oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.controller != widget.controller) {
      _controller.removeListener(_updateClearButton);

      if (oldWidget.controller == null) {
        _controller.dispose();
      }

      _controller = widget.controller ?? TextEditingController();
      _controller.addListener(_updateClearButton);
      _hasText = _controller.text.isNotEmpty;
    }
  }

  void _updateClearButton() {
    final hasText = _controller.text.isNotEmpty;

    if (_hasText != hasText) {
      setState(() => _hasText = hasText);
    }
  }

  void _clearSearch() {
    _controller.clear();
    widget.onChanged?.call('');
    widget.onClear?.call();
  }

  @override
  void dispose() {
    _controller.removeListener(_updateClearButton);

    if (widget.controller == null) {
      _controller.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      height: 42,
      child: TextField(
        controller: _controller,
        textInputAction: TextInputAction.search,
        style: TextStyle(fontSize: 13, color: colors.onSurface),
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: TextStyle(
            fontSize: 13,
            color: colors.onSurfaceVariant.withValues(alpha: 0.65),
          ),
          prefixIcon: widget.prefixIcon != null
              ? Icon(widget.prefixIcon, size: 18)
              : null,
          suffixIcon: _hasText
              ? IconButton(
            icon: const Icon(Icons.close_rounded, size: 16),
            onPressed: _clearSearch,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          )
              : null,
          filled: true,
          fillColor: colors.surfaceContainerHighest.withValues(alpha: 0.25),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: colors.outline.withValues(alpha: 0.15),
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(
              color: colors.outline.withValues(alpha: 0.15),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: colors.primary, width: 1.2),
          ),
        ),
        onChanged: widget.onChanged,
      ),
    );
  }
}
