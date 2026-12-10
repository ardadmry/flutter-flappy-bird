import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:okul_odev/game/mainGame.dart';
import 'package:okul_odev/states/gameOver.dart';
import 'package:okul_odev/states/mainMenu.dart';

void main() {
  final game = MainGame();
  runApp(
      GameWidget(game: game,
          initialActiveOverlays: const [mainMenu.id],
          overlayBuilderMap: { //(BuildContext context, MyGame game)
            'mainMenu': (context, _) => mainMenu(game: game),
            'gameOver': (context, _) => GameOver(game: game),
          })
  );
}