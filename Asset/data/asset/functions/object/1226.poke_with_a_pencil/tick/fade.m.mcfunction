#> asset:object/1226.poke_with_a_pencil/tick/fade.m
#
# 補間を止めて不透明度を指定の値にする
#
# @within function asset:object/1226.poke_with_a_pencil/tick/

# 不透明度を変える
    data modify entity @s interpolation_duration set value 0
    $data modify entity @s text_opacity set value $(Opacity)b
