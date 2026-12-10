import 'dart:async';
import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:okul_odev/game/assets.dart';
import 'package:okul_odev/game/conf.dart';
import 'package:okul_odev/game/mainGame.dart';
import 'package:okul_odev/scripts/pipe.dart';

class PipeGroup extends PositionComponent with HasGameReference<MainGame>{

  final _random = Random();
  bool gotScore = false;

  @override
  FutureOr<void> onLoad() {
    position.x = game.size.x;

    final theHeight = game.size.y - Config.groundHeight;
    final spacing = 151 + _random.nextDouble() * (theHeight/4);
    final centerY = spacing + _random.nextDouble() * (theHeight - spacing);
    addAll([
      Pipe(pipePosition: PipePosition.top, height: min(600, centerY - spacing / 2)),
      Pipe(pipePosition: PipePosition.bottom, height: max(10, theHeight - (centerY + spacing / 2))),
    ]);
  }

  @override
  void update(double dt) {
    super.update(dt);
    position.x -= Config.gameSpeed * dt;

    if(position.x < -55){
      removeFromParent();
    }
    if(position.x < 21){
      if(!gotScore) {
        gotScore = true;
        updateScore();
      }
    }
    if(game.restarted){
      removeFromParent();
      game.restarted = false;
    }
  }

  void updateScore(){
    game.bird.score += 1;
    FlameAudio.play(Assets.point);
  }
}