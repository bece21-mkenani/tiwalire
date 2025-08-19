import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:imosys_flutter_package/functions/dialogs.dart';
import 'package:imosys_flutter_package/imosys_flutter_package.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/feature_home/screens/main_screen.dart';
import 'dart:math';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _titleController;
  late AnimationController _bounceController;
  final TextEditingController _nameController = TextEditingController();
  bool _showLoginForm = false;

  @override
  void initState() {
    super.initState();

    _titleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat(reverse: true);

    _bounceController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat(reverse: true);

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _showLoginForm = true);
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bounceController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _saveAndNavigate() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: ImosysTextWidget(
            text: 'Please enter your name',
            align: TextAlign.center,
            color: AppColors.white,
            size: 16,
          ),
          backgroundColor: AppColors.deepGreen,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
      return;
    }
    ImosysDialogs.loadingWithMessage(
      context: context,
      message: "Please wait...",
      circularProgressColor:AppColors.deepGreen,
      dialogMessageColor: AppColors.deepGreen,
      
    );
    try {
      await Future.delayed(const Duration(milliseconds: 4000));
      // Access to hive user name box
      final nameBox = Hive.box('user_profile_box');
      await nameBox.put('child_name', name);
      if (!mounted) return;
      Navigator.of(context).pop();
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (_) => const MainWrapper()));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: ImosysTextWidget(
            text: 'Error saving name: $e',
            align: TextAlign.center,
            color: AppColors.white,
            size: 16,
          ),
          backgroundColor: AppColors.deepGreen,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    }
  }

  Widget _buildBouncingLetter(String letter, Color color) {
    return AnimatedBuilder(
      animation: _bounceController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, sin(_bounceController.value * 2 * pi) * 10),
          child: Text(
            letter,
            style: GoogleFonts.lato(fontSize: 60, color: color),
          ),
        );
      },
    );
  }

  Widget _buildFloatingStar(
    double top,
    double side,
    Color color, {
    bool bottom = false,
  }) {
    return Positioned(
      top: bottom ? null : top,
      left: bottom ? null : side,
      bottom: bottom ? top : null,
      right: bottom ? side : null,
      child: AnimatedBuilder(
        animation: _bounceController,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(0, sin(_bounceController.value * 2 * pi) * 10),
            child: Icon(Icons.star, color: color, size: 30),
          );
        },
      ),
    );
  }

  Widget _buildLoginForm() {
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: Column(
        children: [
          // Name Input Field
          Container(
            width: 250,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(20),
            ),
            child: TextField(
              controller: _nameController,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 20),
              decoration: InputDecoration(
                hintText: "Enter your name",
                hintStyle: GoogleFonts.poppins(color: Colors.grey),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Login Button
          ElevatedButton(
            onPressed: _saveAndNavigate,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.deepGreen,
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: Text(
              "Start Learning!",
              style: GoogleFonts.poppins(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.tertiary,
      body: Padding(
        padding: const EdgeInsets.only(top: 40, left: 8, bottom: 20, right: 8),
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildBouncingLetter("A", AppColors.alphabet),
                      const SizedBox(width: 10),
                      _buildBouncingLetter("B", AppColors.shapes),
                      const SizedBox(width: 10),
                      _buildBouncingLetter("C", AppColors.animals),
                    ],
                  ),
                  const SizedBox(height: 20),
                  AnimatedBuilder(
                    animation: _titleController,
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: 0.05 * sin(_titleController.value * 2 * pi),
                        child: Text(
                          "Tiwalire",
                          style: GoogleFonts.lato(
                            fontSize: 40,
                            color: Colors.white,
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  ImosysTextWidget(
                    text: "Fun learning for bright minds!",
                    size: 18,
                    color: AppColors.offWhite,
                  ),

                  if (_showLoginForm) _buildLoginForm(),
                ],
              ),
            ),
            _buildFloatingStar(50, 30, AppColors.animals),
            _buildFloatingStar(100, 40, AppColors.deepGreen),
            _buildFloatingStar(120, 60, AppColors.alphabet, bottom: true),
            _buildFloatingStar(80, 50, AppColors.amber, bottom: true),
          ],
        ),
      ),
    );
  }
}
