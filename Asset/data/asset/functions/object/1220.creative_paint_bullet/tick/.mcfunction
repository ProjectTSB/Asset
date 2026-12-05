#> asset:object/1220.creative_paint_bullet/tick/
#
# Objectのtick時の処理
#
# @within asset:object/alias/1220/tick

# 前方の敵にゆるく誘導する
    function asset:object/1220.creative_paint_bullet/tick/chase

# super.tick
    execute at @s run function asset:object/super.tick
