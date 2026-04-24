import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Start extends StatefulWidget {
  const Start({super.key, required this.width, required this.height, required this.onTap});
  final double width;
  final double height;
  final VoidCallback onTap;

  @override
  State<Start> createState() => _StartState();
}

class _StartState extends State<Start> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(widget.width * 0.057),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          height: widget.height * 0.1,
          width: widget.width * 0.94,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(15),
          ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'START',
                style: GoogleFonts.leagueGothic(
                  fontSize: widget.width * 0.08,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              SizedBox(width: widget.width * 0.05),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.play_arrow_rounded,
                  size: widget.width * 0.04,
                  color: Colors.black,
                ),
              ),
            ],
          ),
          ),
        ),
      ),
    );
  }
}
