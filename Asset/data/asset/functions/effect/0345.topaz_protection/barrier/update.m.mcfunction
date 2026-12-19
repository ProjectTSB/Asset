#> asset:effect/0345.topaz_protection/barrier/update.m
#
#
#
# @within function
#   asset:effect/0345.topaz_protection/re-given/
#   asset:effect/0345.topaz_protection/tick/reduce_barrier

#> Private
# @private
    #declare score_holder $MaxBarrier
    #declare score_holder $CurrentBarrier
    #declare score_holder $Fluc

# バリア量取得
    data modify storage api: Argument.UUID set from storage asset:context this.UUID
    function api:entity/player/absorption/get

# 残量は浮動小数点誤差で小数第2位が切り捨てられないよう倍率をわずかに上げる
    execute store result score $MaxBarrier Temporary run data get storage asset:context this.MaxBarrier 100
    execute store result score $CurrentBarrier Temporary run data get storage api: Return.Absorption.Amount 100.0000001
    $data modify storage asset:temp Temp.Fluc set value $(Fluc)
    execute store result score $Fluc Temporary run data get storage asset:temp Temp.Fluc 100

# 増減後のバリア量を0から最大値までに収める
    scoreboard players operation $CurrentBarrier Temporary += $Fluc Temporary
    scoreboard players operation $CurrentBarrier Temporary > $0 Const
    execute store result storage asset:context this.Barrier double 0.01 run scoreboard players operation $CurrentBarrier Temporary < $MaxBarrier Temporary

# リセット
    scoreboard players reset $MaxBarrier Temporary
    scoreboard players reset $CurrentBarrier Temporary
    scoreboard players reset $Fluc Temporary
    data remove storage asset:temp Temp

# バリアが尽きたら効果を解除
    execute if data storage asset:context this{Barrier:0d} run data modify storage api: Argument.ID set value 345
    execute if data storage asset:context this{Barrier:0d} run function api:entity/mob/effect/remove/from_id
    execute if data storage asset:context this{Barrier:0d} run return run function api:entity/mob/effect/reset

# バリアを更新
    function asset:effect/0345.topaz_protection/barrier/remove
    function asset:effect/0345.topaz_protection/barrier/add
