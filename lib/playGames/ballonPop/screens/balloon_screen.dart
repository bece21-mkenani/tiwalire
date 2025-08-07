import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:imosys_flutter_package/widgets/imosys_button.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/constants/app_images.dart';
import 'package:tiwalire/playGames/ballonPop/providers/balloon_provider.dart';

class BalloonScreen extends StatelessWidget {
  const BalloonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<BalloonProvider>(context);
    final state = provider.state;

    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        backgroundColor: Colors.orange[800],
        title: ImosysTextWidget(
          text: 'Balloon Pop',
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.only(left: 50, right: 50),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ImosysTextWidget(
                  text: 'Pop the ${state.targetNumber}',
                  size: 20,
                ),
                ImosysTextWidget(
                  text: '(Score: ${state.score})',
                  size: 20,
                  color: Colors.green,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          if (state.showFeedback)
            Builder(
              builder: (context) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: ImosysTextWidget(
                        text: state.isCorrect ? 'Great! 🎉' : 'Try again!',
                        color: Colors.white,
                        size: 20,
                        align: TextAlign.center,
                      ),
                      backgroundColor: state.isCorrect
                          ? Colors.green
                          : Colors.red,
                      duration: const Duration(seconds: 2),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(45),
                      ),
                      margin: EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: MediaQuery.of(context).size.height / 2.5,
                      ),
                    ),
                  );
                });
                return const SizedBox.shrink();
              },
            ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 3,
              padding: const EdgeInsets.all(20),
              children: List.generate(15, (index) {
                final number = index + 1;
                return GestureDetector(
                  onTap: () => provider.popBalloon(number),
                  child: BalloonWidget(number: number),
                );
              }),
            ),
          ),
          ImosysButton(
            text: 'New Game',
            onTap: provider.resetGame,
            color: AppColors.tertiary,
            width: 110,
            textSize: 18,
            verticalPadding: 6,
            borderRadius: 45,
          ),
          SizedBox(height: 15),
        ],
      ),
    );
  }
}

class BalloonWidget extends StatelessWidget {
  final int number;

  const BalloonWidget({super.key, required this.number});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.orange.withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: const Offset(0, 3), // changes position of shadow
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(AppImages.balloonImage),
            ),
          ),
          Text(
            '$number',
            style: TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
