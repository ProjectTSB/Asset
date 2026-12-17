#> asset:object/1225.big_triangle/tick/
#
# Objectのtick時の処理
#
# @within asset:object/alias/1225/tick

# Tick加算
    scoreboard players add @s General.Object.Tick 1

# 速度 (0.1m/tick単位): 20tick目までは5、21tick目から1ずつ下げ、25tick目で0にする
    scoreboard players set $Speed Lib 25
    scoreboard players operation $Speed Lib -= @s General.Object.Tick
    execute if score $Speed Lib matches 6.. run scoreboard players set $Speed Lib 5
# 壁で跳ね返りつつ前進
    execute if score $Speed Lib matches 1.. run function lib:reflection_bullet/
    scoreboard players reset $Speed Lib

# 回転の見た目
    function asset:object/1225.big_triangle/tick/spin

# 移動後の位置を中心にした2m四方の箱に敵がいればダメージ処理
    execute at @s positioned ~-1 ~-1 ~-1 if entity @e[type=#lib:living_without_player,tag=Enemy,tag=!Uninterferable,dx=1,dy=1,dz=1] run function asset:object/1225.big_triangle/tick/damage/

# 消滅処理
    kill @s[scores={General.Object.Tick=30..}]
