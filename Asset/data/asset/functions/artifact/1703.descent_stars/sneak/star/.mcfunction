#> asset:artifact/1703.descent_stars/sneak/star/
#
# 星を1つ召喚し、残りがあれば繰り返す
#
# @within function
#   asset:artifact/1703.descent_stars/sneak/3.main
#   asset:artifact/1703.descent_stars/sneak/star/

# x, z方向にランダムにずらす量 (±2.5m)
    execute store result storage asset:temp 1BB.Offset.X double 0.01 run random value -250..250
    execute store result storage asset:temp 1BB.Offset.Z double 0.01 run random value -250..250
# 召喚
    function asset:artifact/1703.descent_stars/sneak/star/summon.m with storage asset:temp 1BB.Offset
# 残りがあれば繰り返す
    scoreboard players remove $1BB.Stars Temporary 1
    execute if score $1BB.Stars Temporary matches 1.. run function asset:artifact/1703.descent_stars/sneak/star/
