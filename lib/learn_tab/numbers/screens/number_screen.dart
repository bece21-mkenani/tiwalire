import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/imosys_flutter_package.dart';
import 'package:provider/provider.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/learn_tab/shapes/data/shapes_repository.dart';
import 'package:tiwalire/learn_tab/shapes/screens/shapes_colors_screen.dart';
import 'package:tiwalire/utilities/app_tills.dart';
import '../providers/number_provider.dart';
import '../widgets/number_card.dart';

class NumberScreen extends StatelessWidget {
  const NumberScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final numberProvider = Provider.of<NumberProvider>(context);
    final current = numberProvider.currentNumber;
    final player = AudioPlayer();

    return Scaffold(
      backgroundColor: Colors.orange[50],
      appBar: AppBar(
        title: ImosysTextWidget(
          text: "Number Learning",
          size: 24,
          color: AppColors.white,
        ),
        backgroundColor: Colors.orange[800],
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          Expanded(
            flex: 4,
            child: NumberCard(
              numberModel: current,
              onTapSound: () => player.play(AssetSource(current.soundAsset)),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: numberProvider.isLastNumber
                ? SizedBox(
                    width: double.infinity,
                    child: FloatingActionButton(
                      backgroundColor: AppColors.tertiary,
                      foregroundColor: AppColors.white,
                      onPressed: () {
                        AppUtils.completeGame(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ChangeNotifierProvider(
                              create: (_) => ShapeProvider(),
                              child: const ShapesColorsScreen(),
                            ),
                          ),
                        );
                      },
                      child: ImosysTextWidget(
                        text: 'Complete',
                        size: 18,
                        color: AppColors.white,
                      ),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, size: 40),
                        onPressed: numberProvider.previousNumber,
                        color: Colors.orange[800],
                      ),
                      IconButton(
                        icon: const Icon(Icons.arrow_forward, size: 40),
                        onPressed: numberProvider.nextNumber,
                        color: Colors.orange[800],
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
