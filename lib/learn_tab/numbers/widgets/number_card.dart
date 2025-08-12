

// Card widget for displaying a number, image, and name
import 'package:flutter/material.dart';
import 'package:imosys_flutter_package/imosys_flutter_package.dart';
import 'package:tiwalire/constants/app_colors.dart';
import 'package:tiwalire/learn_tab/numbers/models/number_model.dart';

class NumberCard extends StatelessWidget {
  final NumberModel numberModel;
  final VoidCallback onTapSound;

  const NumberCard({
    super.key,
    required this.numberModel,
    required this.onTapSound,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width * 0.9,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ImosysTextWidget(text: 
                numberModel.number,
                size: 50,
                fontWeight: FontWeight.bold,
                color: AppColors.tertiary
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 160,
                height: 160,
                child: ClipRRect(
                  borderRadius:BorderRadiusGeometry.circular(12) ,
                  child: Image.asset(numberModel.imageAsset, fit:BoxFit.cover,)),
              ),
              const SizedBox(height: 20),
              ImosysTextWidget(text: 
                numberModel.name,
                style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w500),
              ),
              IconButton(
                icon: const Icon(Icons.volume_up, color: Colors.blue,size: 40,),
                onPressed: onTapSound,
              )
            ],
          ),
        ),
      ),
    );
  }
}
