#> asset:artifact/1705.super_ultra_mega_invincible_pencil_sword/trigger/poke/sweep
#
# ヒット判定
#
# @within function
#   asset:artifact/1705.super_ultra_mega_invincible_pencil_sword/trigger/3.main
#   asset:artifact/1705.super_ultra_mega_invincible_pencil_sword/trigger/poke/sweep

# 当たり判定
    execute positioned ~-0.75 ~-0.75 ~-0.75 run tag @e[type=#lib:living_without_player,tag=Enemy,tag=!Uninterferable,dx=0.5,dy=0.5,dz=0.5] add 1BD.Hit
# 残り回数を減らす
    scoreboard players remove $1BD.Step Temporary 1
# 残り回数があり、次の位置が壁でなければ前進
    execute if score $1BD.Step Temporary matches 1.. positioned ^ ^ ^0.5 if block ~ ~ ~ #lib:no_collision/ run function asset:artifact/1705.super_ultra_mega_invincible_pencil_sword/trigger/poke/sweep
