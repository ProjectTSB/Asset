#> asset:object/1226.poke_with_a_pencil/tick/
#
# Objectのtick時の処理
#
# @within asset:object/alias/1226/tick

#> Private
# @private
    #declare score_holder $1226.Frame

# Tick加算
    scoreboard players add @s General.Object.Tick 1

# 消滅処理
    execute if score @s General.Object.Tick matches 9.. run return run function asset:object/1226.poke_with_a_pencil/tick/kill

# 先端に風圧を出す
# 1tick目は前進前の先端 (1.00m先)、4tick目は前進が2/3進んだ時点の先端 (2.79m先)
    execute if score @s General.Object.Tick matches 1 rotated as @s positioned ^ ^ ^1.0 run function asset:object/1226.poke_with_a_pencil/tick/summon_wind
    execute if score @s General.Object.Tick matches 4 rotated as @s positioned ^ ^ ^2.79 run function asset:object/1226.poke_with_a_pencil/tick/summon_wind

# 2tick目から3tickかけて前へ進める
    execute if score @s General.Object.Tick matches 2 run function asset:object/1226.poke_with_a_pencil/tick/move
    execute if score @s General.Object.Tick matches 2 on passengers run function asset:object/1226.poke_with_a_pencil/tick/move

# 2tickごとに文字を切り替える
    scoreboard players operation $1226.Frame Temporary = @s General.Object.Tick
    scoreboard players operation $1226.Frame Temporary %= $2 Const
    execute if score $1226.Frame Temporary matches 0 run function asset:object/1226.poke_with_a_pencil/change_frame/
    scoreboard players reset $1226.Frame Temporary

# 前進が終わった後の3tickで、1tickごとに薄くする (170 → 100 → 40)
    execute if score @s General.Object.Tick matches 6 run function asset:object/1226.poke_with_a_pencil/tick/fade.m {Opacity:-86}
    execute if score @s General.Object.Tick matches 6 on passengers run function asset:object/1226.poke_with_a_pencil/tick/fade.m {Opacity:-86}
    execute if score @s General.Object.Tick matches 7 run function asset:object/1226.poke_with_a_pencil/tick/fade.m {Opacity:100}
    execute if score @s General.Object.Tick matches 7 on passengers run function asset:object/1226.poke_with_a_pencil/tick/fade.m {Opacity:100}
    execute if score @s General.Object.Tick matches 8 run function asset:object/1226.poke_with_a_pencil/tick/fade.m {Opacity:40}
    execute if score @s General.Object.Tick matches 8 on passengers run function asset:object/1226.poke_with_a_pencil/tick/fade.m {Opacity:40}
