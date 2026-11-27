
import 'dart:async';
import 'package:flutter/material.dart';

class field_model extends StatefulWidget {
  const field_model({
    super.key,
    required this.screenwidth,
    required this.hint,
    this.onChanged,
  });

  final double screenwidth;
  final String hint;
  final ValueChanged<String>? onChanged;

  @override
  State<field_model> createState() => _field_modelState();
}

class _field_modelState extends State<field_model> {
  Timer? _debounce;

  void _search(String value) {
    _debounce?.cancel();

    _debounce = Timer(const Duration(milliseconds: 400), () {
      widget.onChanged?.call(value);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.screenwidth * 0.9,
      child: TextField(
        onChanged: _search,
        decoration: InputDecoration(
          prefixIcon: const Icon(
            Icons.search,
            size: 19,
            color: Colors.black54,
          ),
          hintText: widget.hint,
          hintStyle: const TextStyle(
            color: Colors.black54,
          ),
          fillColor: Colors.grey[200],
          filled: true,
          enabledBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(32)),
            borderSide: BorderSide(
              color: Colors.grey,
              width: 1,
            ),
          ),
          focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(32)),
            borderSide: BorderSide(
              color: Colors.grey,
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
}
