#> asset:object/1226.poke_with_a_pencil/tick/move
#
# translationを前方へ補間する
#
# @within function asset:object/1226.poke_with_a_pencil/tick/

# 3tickかけて2.5m前へ
    data modify entity @s start_interpolation set value 0
    data modify entity @s interpolation_duration set value 3
    data modify entity @s transformation.translation[2] set value 2.5f
