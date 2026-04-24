import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:spy_dz/comps/words.dart';
import 'package:spy_dz/add_pack.dart';

class Category extends StatefulWidget {
  final List<String> categories;
  final List<bool> selectedCategories;

  const Category({super.key, required this.categories, required this.selectedCategories});

  @override
  State<Category> createState() => _CategoryState();
}

class _CategoryState extends State<Category> {
  late List<String> categories;
  late List<bool> selectedCategories;

  @override
  void initState() {
    super.initState();
    // Copy the lists to modify them locally before saving/returning
    categories = List.from(widget.categories);
    selectedCategories = List.from(widget.selectedCategories);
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
              // ─── Header: CATEGORY + back icon ───
              GestureDetector(
                onTap: () => Navigator.pop(context, {
                  'categories': categories,
                  'selectedCategories': selectedCategories,
                }),
                child: Words(
                  width: width,
                  height: height,
                  text: 'CATEGORY',
                  color1: const Color(0xff2C2F36),
                  color2: Colors.white,
                  color3: const Color(0xffFF6039),
                  icon: const Icon(Icons.undo_rounded, color: Colors.white),
                  isSelected: false,
                ),
              ),
              SizedBox(height: height * 0.02),
              // ─── Scrollable category list ───
              Expanded(
                child: ListView.separated(
                  itemCount: categories.length,
                  separatorBuilder: (context, index) =>
                      SizedBox(height: height * 0.012),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedCategories[index] =
                              !selectedCategories[index];
                        });
                      },
                      child: Center(
                        child: Words(
                          width: width,
                          height: height,
                          text: categories[index],
                          color1: const Color(0xff2C2F36),
                          color2: Colors.white,
                          color3: const Color(0xffFF6039),
                          icon: Icon(
                            selectedCategories[index]
                                ? Icons.check_circle_rounded
                                : Icons.circle_outlined,
                            color: selectedCategories[index]
                                ? const Color(0xffFF6039)
                                : const Color(0xff85888F),
                          ),
                          isSelected: selectedCategories[index],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: height * 0.015),
              // ─── ADD A PACK button ───
              GestureDetector(
                onTap: () async {
                  final newPackName = await Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AddPack()),
                  );
                  if (newPackName != null && newPackName is String) {
                    setState(() {
                      categories.add(newPackName.toUpperCase());
                      selectedCategories.add(true);
                    });
                  }
                },
                child: Container(
                  width: width * 0.89,
                  height: height * 0.08,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Text(
                      'ADD A PACK',
                      style: GoogleFonts.leagueGothic(
                        fontSize: width * 0.08,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: height * 0.03),
            ],
          ),
        ),
      ),
    );
  }
}

