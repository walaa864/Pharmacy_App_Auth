import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pharmacy_application/helper/sizes.dart';

class FigmaStepperField extends StatefulWidget {
  final String label;
  final TextEditingController controller;

  const FigmaStepperField({
    super.key,
    required this.label,
    required this.controller,
  });

  @override
  State<FigmaStepperField> createState() => _FigmaStepperFieldState();
}

class _FigmaStepperFieldState extends State<FigmaStepperField> {
  @override
  void initState() {
    super.initState();

    if (widget.controller.text.isEmpty) {
      widget.controller.text = "1";
    }
  }

  void _updateValue(int delta) {
    int currentValue = int.tryParse(widget.controller.text) ?? 1;
    int newValue = currentValue + delta;

    if (newValue >= 1) {
      setState(() {
        widget.controller.text = newValue.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: CustomSizes.customW(context) * 0.05,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Color(0xFF0A1624),
            ),
          ),
          SizedBox(height: CustomSizes.customH(context) * 0.008),
          Card(
            color: const Color(0xffF6FFFF),
            child: TextFormField(
              controller: widget.controller,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: (value) {
                if (value.isEmpty) {
                  widget.controller.text = "1";
                }
              },
              decoration: InputDecoration(
                suffixIcon: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () => _updateValue(1),
                      child: const Icon(
                        Icons.arrow_drop_up,
                        size: 25,
                        color: Color(0xFF888787),
                      ),
                    ),
                    InkWell(
                      onTap: () => _updateValue(-1),
                      child: const Icon(
                        Icons.arrow_drop_down,
                        size: 25,
                        color: Color(0xFF888787),
                      ),
                    ),
                  ],
                ),
                fillColor: const Color(0xff22B93526),
                filled: true,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xff22B93526)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Color(0xff22B93526)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
