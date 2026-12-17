#> asset:object/1227.pencil_poke_wind/summon/
#
# Object召喚処理の呼び出し時に実行されるfunction
#
# @within asset:object/alias/1227/summon

# 実行向きを取得して召喚する
    execute as 0-0-0-0-0 in minecraft:overworld positioned as @s run tp @s ~ ~ ~ ~ ~
    data modify storage asset:temp Args.Rotation set from entity 0-0-0-0-0 Rotation
    function asset:object/1227.pencil_poke_wind/summon/.m with storage asset:temp Args
    data remove storage asset:temp Args
