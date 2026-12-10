import 'dart:async';

import 'package:flame/components.dart';
import 'package:flame/flame.dart';
import 'package:okul_odev/game/assets.dart';
import 'package:okul_odev/game/mainGame.dart';


class Background extends SpriteComponent with HasGameReference<MainGame>{
  final int bgType;
  Background({this.bgType = 0});

  @override
  FutureOr<void> onLoad() async
  {
    String bgPath;
    if(bgType == 1){
      bgPath = Assets.bgDark;
    }else{
      bgPath = Assets.bg;
    }
    final background = await Flame.images.load(bgPath);
    size = game.size;
    sprite = Sprite(background);
  }
}