import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PlayerCart extends StatefulWidget {
  const PlayerCart({
    super.key,
    required this.width,
    required this.height,
    required this.color1,
    required this.color2,
    required this.text,
    required this.value,
    required this.onChanged,
    this.maxValue,
  });
  final double width;
  final double height;
  final Color color1;
  final Color color2;
  final String text;
  final int value;
  final ValueChanged<int> onChanged;
  final int? maxValue;

  @override
  State<PlayerCart> createState() => _PlayerCartState();
}

class _PlayerCartState extends State<PlayerCart> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height * 0.15,
      width: widget.width * 0.40,
      decoration: BoxDecoration(
        color: widget.color1,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: widget.width * 0.1),
            child: Text(
              widget.text,
              style: GoogleFonts.leagueGothic(
                fontSize: widget.width * 0.08,
                fontWeight: FontWeight.w500,
                color: widget.color2,
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  if (widget.value > 0) {
                    widget.onChanged(widget.value - 1);
                  }
                },
                child: Container(
                  height: widget.height * 0.04,
                  width: widget.height * 0.04,
                  decoration: BoxDecoration(
                    color: widget.color2,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Icon(
                    Icons.arrow_back_ios_new,
                    size: widget.width * 0.04,
                    color: Color(0xffffffff),
                  ),
                ),
              ),
              SizedBox(width: widget.width * 0.01),
              Container(
                height: widget.height * 0.06,
                width: widget.height * 0.06,
                decoration: BoxDecoration(
                  color: widget.color2,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Center(
                  child: Text(
                    widget.value.toString(),
                    style: GoogleFonts.leagueGothic(
                      fontSize: widget.width * 0.06,
                      fontWeight: FontWeight.w500,
                      color: const Color.fromARGB(255, 255, 255, 255),
                    ),
                  ),
                ),
              ),
              SizedBox(width: widget.width * 0.01),
              GestureDetector(
                onTap: () {
                   if (widget.maxValue == null || widget.value < widget.maxValue!) {
                     widget.onChanged(widget.value + 1);
                   }
                },
                child: Container(
                  height: widget.height * 0.04,
                  width: widget.height * 0.04,
                  decoration: BoxDecoration(
                    color: widget.color2,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Icon(
                    Icons.arrow_forward_ios,
                    size: widget.width * 0.04,
                    color: Color(0xffffffff),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
