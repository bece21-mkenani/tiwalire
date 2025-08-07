import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/widgets/imosys_button.dart';
import 'package:imosys_flutter_package/widgets/imosys_text_widget.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/playGames/latterMatch/models/alphabet_model.dart';
import '../providers/alphabet_provider.dart';
import '../widgets/alphabet_card.dart';

class AlphabetScreen extends StatelessWidget {
  const AlphabetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AlphabetProvider(),
      child: Scaffold(
        backgroundColor: Colors.orange[50],
        appBar: AppBar(
          title: ImosysTextWidget(
            text: "Upper & Lowercase Match",
            size: 24,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          backgroundColor: AppColors.tertiary,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),

        body: const _AlphabetGameBody(),
      ),
    );
  }
}

class _AlphabetGameBody extends StatelessWidget {
  const _AlphabetGameBody();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AlphabetProvider>(context);
    final state = provider.state;

    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 30),
              _buildScorePanel(state),
              const SizedBox(height: 30),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: state.alphabetPairs.length,
                  itemBuilder: (context, index) {
                    final pair = state.alphabetPairs[index];
                    final letter = index.isEven
                        ? pair.uppercase
                        : pair.lowercase;

                    return AlphabetCard(
                      letter: letter,
                      isMatched: pair.isMatched,
                      isSelected: state.selectedLetter == letter,
                      isVisible: pair.isVisible,
                      onTap: () => provider.selectLetter(letter),
                    );
                  },
                ),
              ),
              _buildGameControls(provider),
              const SizedBox(height: 20),
            ],
          ),
        ),
        if (state.showFeedback)
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedOpacity(
                opacity: state.showFeedback ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 300),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 20,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: ImosysTextWidget(
                      text: state.feedbackMessage!,
                      size: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      align: TextAlign.center,
                      maxLines: 2,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildScorePanel(AlphabetGameState state) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.tertiary.withOpacity(0.2),
            blurRadius: 5,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            children: [
              const ImosysTextWidget(
                text: 'SCORE',
                size: 16,
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
              ImosysTextWidget(
                text: '${state.score}',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.tertiary,
                ),
              ),
            ],
          ),
          Column(
            children: [
              const ImosysTextWidget(
                text: 'ATTEMPTS',
                size: 16,
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
              ImosysTextWidget(
                text: '${state.attempts}',
                size: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.tertiary,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGameControls(AlphabetProvider provider) {
    return ImosysButton(
      text: 'New Letters',
      width: 110,
      onTap: provider.resetGame,
      color: AppColors.tertiary,
      textColor: Colors.white,
      verticalPadding: 6,
      borderRadius: 45,
      textSize: 20,
      textFontWeight: FontWeight.bold,
    );
  }
}
