#> asset:object/1221.perish_star/tick/
#
# Objectのtick時の処理
#
# @within asset:object/alias/1221/tick

# 待機中
    execute unless data storage asset:context this{StartDelay:0} run return run function asset:object/1221.perish_star/tick/wait

# 落下
    execute at @s run function asset:object/super.tick
