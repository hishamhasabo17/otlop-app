import 'package:flutter/material.dart';

class CustomForm extends StatefulWidget {
  final String hintText;
  final IconData? suffix;
  final bool obscureText;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const CustomForm({
    super.key,
    required this.hintText,
    this.suffix,
    this.obscureText = false,
    required this.controller,
    this.validator,
  });

  @override
  State<CustomForm> createState() => _CustomFormState();
}

class _CustomFormState extends State<CustomForm> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 5),
      child: SizedBox(
        height: 50,
        child: TextFormField(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: widget.validator,
          controller: widget.controller,
          obscureText: widget.obscureText && _hidden,
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: const TextStyle(
              color: Color(0xff9E9E9E),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
            filled: true,
            fillColor: Colors.white,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            suffixIcon: widget.obscureText
                ? IconButton(
                    onPressed: () => setState(() => _hidden = !_hidden),
                    icon: Icon(
                      _hidden ? Icons.visibility_off : Icons.visibility,
                      color: const Color(0xff9E9E9E),
                      size: 20,
                    ),
                  )
                : (widget.suffix != null ? Icon(widget.suffix) : null),
          ),
        ),
      ),
    );
  }
}
