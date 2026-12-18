#> asset:object/1161.ice_brand_arts/tick/
#
# Objectのtick時の処理
#
# @within asset:object/alias/1161/tick

# Tick加算
    scoreboard players add @s General.Object.Tick 1

# 右クリックされたら回収して、以降の処理はしない
    execute on passengers if data entity @s interaction run return run function asset:object/1161.ice_brand_arts/pick/

# 落下処理
    execute unless entity @s[tag=1161.Land] at @s run function asset:object/1161.ice_brand_arts/tick/fall
    execute unless entity @s[tag=1161.Land] at @s run function asset:object/1161.ice_brand_arts/tick/fall
    execute unless entity @s[tag=1161.Land] at @s run function asset:object/1161.ice_brand_arts/tick/fall

# 消滅処理
    execute at @s[scores={General.Object.Tick=600..}] run function asset:object/1161.ice_brand_arts/tick/kill
