import 'package:counter/core/theme/theme.dart';
import 'package:counter/core/widgets/counter_button/counter_button.dart';
import 'package:counter/core/widgets/counter_circle/counter_circle.dart';
import 'package:counter/features/home/provider/counter_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;

    final counter = ref.watch(counterProvider);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.lightBlue,
            AppTheme.limeGreen,
            AppTheme.lightBlue,
          ]
        )
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CounterCircle(
                  counter: counter,
                  height: screenHeight,
                  width: screenWidth,
                ),

                SizedBox(height: screenHeight * 0.08,),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CounterButton(
                      width: screenWidth, 
                      height: screenHeight,
                      backgroundColor: AppTheme.redBtn,
                      icon: Icons.remove_rounded,
                      onPress: () {
                        final dec = ref.read(counterProvider.notifier);
                        dec.decrement();
                      },
                    ),

                    CounterButton(
                      width: screenWidth, 
                      height: screenHeight,
                      backgroundColor: AppTheme.blueBtn,
                      icon: Icons.restart_alt_rounded,
                      onPress: () {
                        final reset = ref.read(counterProvider.notifier);
                        reset.reset();
                      },
                    ),

                    CounterButton(
                      width: screenWidth, 
                      height: screenHeight,
                      backgroundColor: AppTheme.greenBtn,
                      icon: Icons.add,
                      onPress: () {
                        final inc = ref.read(counterProvider.notifier);
                        inc.increment();
                      },
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

