#> asset:object/1227.pencil_poke_wind/tick/
#
# Objectのtick時の処理
#
# @within asset:object/alias/1227/tick

# Tick加算
    scoreboard players add @s General.Object.Tick 1

# 消滅処理
    execute if score @s General.Object.Tick matches 4.. run return run function asset:object/1227.pencil_poke_wind/tick/kill

# 次の円に切り替える
    function asset:object/1227.pencil_poke_wind/change_frame/
