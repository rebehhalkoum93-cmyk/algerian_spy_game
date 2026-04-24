import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Words extends StatefulWidget {
  const Words({
    super.key,
    required this.width,
    required this.height,
    required this.text,
    required this.color1,
    required this.color2,
    required this.color3,
    required this.icon,
    this.isSelected = false,
  });
  final double width;
  final double height;
  final String text;
  final Color color1;
  final Color color2;
  final Color color3;
  final Widget icon;
  final bool isSelected;
  @override
  State<Words> createState() => _WordsState();
}

class _WordsState extends State<Words> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width * 0.89,
      height: widget.height * 0.08,
      decoration: BoxDecoration(
        color: widget.color1,
        borderRadius: BorderRadius.circular(15),
        border: widget.isSelected
            ? Border.all(color: widget.color3, width: 1.5)
            : null,
      ),
      child: Row(
        children: [
          Padding(
            padding: EdgeInsets.only(left: widget.width * 0.04),
            child: Text(
              widget.text,
              style: GoogleFonts.leagueGothic(
                fontSize: widget.width * 0.08,
                fontWeight: FontWeight.w500,
                color: widget.color2,
              ),
            ),
          ),
          Spacer(),
          Padding(
            padding: EdgeInsets.only(right: widget.width * 0.04),
            child: widget.icon,
          ),
        ],
      ),
    );
  }
}
