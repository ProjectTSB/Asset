#> asset:artifact/0101.grimoire/trigger/ballet/water_summon_check_ground
#
# 水のObjectの召喚位置を調整する
# 下にブロックがあるならそのブロックの上に、なければその場に召喚する
#
# @within function asset:artifact/0101.grimoire/trigger/ballet/water_hit

# 下にブロックがあるなら、そのブロックの上に出す
    execute unless block ~ ~-1 ~ #lib:no_collision/ align y run return run function asset:artifact/0101.grimoire/trigger/ballet/water_summon

# 下にブロックがなければその場に出す
    function asset:artifact/0101.grimoire/trigger/ballet/water_summon
