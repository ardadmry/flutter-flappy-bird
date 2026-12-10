import 'package:flutter/material.dart';
import 'package:okul_odev/game/assets.dart';
import 'package:okul_odev/game/mainGame.dart';
import 'package:okul_odev/states/stateManagement.dart';

class GameOver extends StatelessWidget{
  final MainGame game;
  static const String id = 'gameOver';

  const GameOver({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    game.pauseEngine();
    return Material(
      color: Colors.black45,
      child: Center( child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          //const SizedBox(height: 190),
          SizedBox( //game over sprite
            width: 288,
            height: 63,
            child: Image.asset("assets/images/${Assets.gameOver}",fit: BoxFit.fill,filterQuality: FilterQuality.none)),
          const SizedBox(height: 50),
          SizedBox( //score window
              width: 452,
              height: 228,
              child: Stack(children: [
                  Image.asset("assets/images/${Assets.scoreWindow}",fit: BoxFit.fill,filterQuality: FilterQuality.none,width: 452, height: 228),
            Positioned( //score
                top: 63,
                left: 320,
                child: Text('${game.bird.score}',style: const TextStyle(fontSize: 30,fontWeight: FontWeight.bold,fontFamily: 'Game'))),
            Positioned( //highscore
                top: 147,
                left: 320,
                child: Text('${StateManagement.highScore}',style: const TextStyle(fontSize: 30,fontWeight: FontWeight.bold,fontFamily: 'Game')))
              ])),
          const SizedBox(height: 50),
          Row(children: [
            const SizedBox(width: 10),
            GestureDetector( //retry button
              onTap: (){
                restartGame();
                StateManagement.gameOver = false;
              },
              child: SizedBox(
                  width: 156,
                  height: 87,
                  child: Image.asset("assets/images/${Assets.retryButton}",fit: BoxFit.fill,filterQuality: FilterQuality.none))),
            const SizedBox(width: 80),
            GestureDetector( //back to menu button
                onTap: (){
                  backToMenu();
                  StateManagement.inMenu = true;
                  StateManagement.inGame = false;
                  StateManagement.gameOver = false;
                },
                child: SizedBox(
                    width: 156,
                    height: 87,
                    child: Image.asset("assets/images/${Assets.backButton}",fit: BoxFit.fill,filterQuality: FilterQuality.none)))
          ]),
        ],
      ),
      ),
    );
  }
  void restartGame(){
    game.bird.reset();
    game.interval.timer.reset();
    game.overlays.remove('gameOver');
    game.resumeEngine();
  }
  void backToMenu(){
    game.bird.reset();
    game.overlays.remove('gameOver');
    game.overlays.add('mainMenu');
  }
}