import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spy_dz/comps/words.dart';

class AddPack extends StatefulWidget {
  const AddPack({super.key});

  @override
  State<AddPack> createState() => _AddPackState();
}

class _AddPackState extends State<AddPack> {
  final TextEditingController _packNameController = TextEditingController();
  final TextEditingController _wordController = TextEditingController();
  final List<String> _words = ['PERS1', 'PERS1', 'PERS1']; // Initial mock data

  void _addWord() {
    if (_wordController.text.trim().isNotEmpty) {
      setState(() {
        _words.add(_wordController.text.trim().toUpperCase());
        _wordController.clear();
      });
    }
  }

  void _removeWord(int index) {
    setState(() {
      _words.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.sizeOf(context).width;
    double height = MediaQuery.sizeOf(context).height;

    return Scaffold(
      backgroundColor: const Color(0xff161616),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            children: [
              SizedBox(height: height * 0.02),
              // ─── Header: PACK NAME : + Input ───
              Container(
                width: width * 0.89,
                height: height * 0.08,
                decoration: BoxDecoration(
                  color: const Color(0xff2C2F36),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: width * 0.04),
                      child: Text(
                        'PACK NAME :',
                        style: GoogleFonts.leagueGothic(
                          fontSize: width * 0.08,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(
                          right: 8,
                          top: 8,
                          bottom: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextField(
                          controller: _packNameController,
                          cursorColor: Colors.black,
                          style: GoogleFonts.leagueGothic(
                            fontSize: width * 0.06,
                            color: Colors.black,
                          ),
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 8,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.03),
              // ─── WORDLIST Divider ───
              Row(
                children: [
                  const Expanded(child: Divider(color: Colors.grey)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      'WORDLIST',
                      style: GoogleFonts.leagueGothic(
                        fontSize: width * 0.07,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const Expanded(child: Divider(color: Colors.grey)),
                ],
              ),
              SizedBox(height: height * 0.02),
              // ─── Words List ───
              Expanded(
                child: ListView.separated(
                  itemCount: _words.length,
                  separatorBuilder: (context, index) =>
                      SizedBox(height: height * 0.012),
                  itemBuilder: (context, index) {
                    return Words(
                      width: width,
                      height: height,
                      text: _words[index],
                      color1: const Color(0xff2C2F36),
                      color2: Colors.white,
                      color3: const Color(0xffFF6039),
                      isSelected: true,
                      icon: GestureDetector(
                        onTap: () => _removeWord(index),
                        child: Icon(
                          Icons.delete_forever_rounded,
                          color: Colors.black,
                          size: width * 0.07,
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: height * 0.04),

              Row(
                children: [
                  const Expanded(child: Divider(color: Colors.grey)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      'ADD A WORD',
                      style: GoogleFonts.leagueGothic(
                        fontSize: width * 0.07,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const Expanded(child: Divider(color: Colors.grey)),
                ],
              ),
              // ─── Word Input Field ───
              Container(
                width: width * 0.89,
                height: height * 0.08,
                margin: EdgeInsets.only(bottom: height * 0.015),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: const Color(0xffFF6039), width: 2),
                ),
                child: TextField(
                  controller: _wordController,
                  cursorColor: Colors.black,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.leagueGothic(
                    fontSize: width * 0.07,
                    color: Colors.black,
                  ),
                  decoration: InputDecoration(
                    hintText: 'ENTER WORD HERE',
                    hintStyle: GoogleFonts.leagueGothic(
                      color: Colors.grey.shade600,
                      fontSize: width * 0.07,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              // ─── ADD A WORD button ───
              GestureDetector(
                onTap: _addWord,
                child: Container(
                  width: width * 0.89,
                  height: height * 0.08,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Text(
                      'ADD A WORD',
                      style: GoogleFonts.leagueGothic(
                        fontSize: width * 0.08,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
              // ─── DONE button (Hidden in screenshot but implied for returning) ───
              SizedBox(height: height * 0.01),
              GestureDetector(
                onTap: () {
                  if (_packNameController.text.isNotEmpty) {
                    Navigator.pop(context, _packNameController.text);
                  } else {
                    Navigator.pop(context);
                  }
                },
                child: Text(
                  'BACK TO CATEGORIES',
                  style: GoogleFonts.leagueGothic(
                    fontSize: width * 0.05,
                    color: Colors.grey,
                  ),
                ),
              ),
              SizedBox(height: height * 0.02),
            ],
          ),
        ),
      ),
    );
  }
}
