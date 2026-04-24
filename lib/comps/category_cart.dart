import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CategoryCart extends StatefulWidget {
  const CategoryCart({super.key, required this.width, required this.height});
  final double width;
  final double height;
  @override
  State<CategoryCart> createState() => _CategoryCartState();
}

class _CategoryCartState extends State<CategoryCart> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height * 0.3,
      width: widget.width * 0.45,
      decoration: BoxDecoration(
        color: Color(0xffFF6039),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(widget.width * 0.04),
            child: Container(
              height: widget.height * 0.1,
              width: widget.height * 0.1,
              decoration: BoxDecoration(
                color: Color(0xffE9A391),
                borderRadius: BorderRadius.circular(50),
              ),
              child: Icon(Icons.sports_esports, size: widget.width * 0.1),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: widget.width * 0.04),
            child: Text(
              'CHANGE \nCATEGORIES',
              style: GoogleFonts.leagueGothic(
                fontSize: widget.width * 0.08,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
