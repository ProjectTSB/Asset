#> asset:effect/0345.topaz_protection/barrier/update
#
#
#
# @within function
#   asset:effect/0345.topaz_protection/re-given/
#   asset:effect/0345.topaz_protection/tick/reduce_barrier

#> Private
# @private
    #declare score_holder $E345.MaxBarrier
    #declare score_holder $E345.CurrentBarrier

#> バリアの増減量（100倍）
# @within function
#   asset:effect/0345.topaz_protection/re-given/
#   asset:effect/0345.topaz_protection/tick/reduce_barrier
#   asset:effect/0345.topaz_protection/barrier/update
    #declare score_holder $E345.Fluc

# バリア量取得
    data modify storage api: Argument.UUID set from storage asset:context this.UUID
    function api:entity/player/absorption/get

# バリアの上限と残量を100倍して取得
    execute store result score $E345.MaxBarrier Temporary run data get storage asset:context this.MaxBarrier 100
    execute store result score $E345.CurrentBarrier Temporary run data get storage api: Return.Absorption.Amount 100

# 増減後のバリア量を0から最大値までに収める
    scoreboard players operation $E345.CurrentBarrier Temporary += $E345.Fluc Temporary
    scoreboard players operation $E345.CurrentBarrier Temporary > $0 Const
    execute store result storage asset:context this.Barrier double 0.01 run scoreboard players operation $E345.CurrentBarrier Temporary < $E345.MaxBarrier Temporary

# リセット
    scoreboard players reset $E345.MaxBarrier
    scoreboard players reset $E345.CurrentBarrier
    scoreboard players reset $E345.Fluc

# バリアが尽きたら効果を解除
    execute if data storage asset:context this{Barrier:0d} run return run function asset:effect/0345.topaz_protection/barrier/break

# 同じ優先度のバリアの末尾に付け直す
    function asset:effect/0345.topaz_protection/barrier/remove
    function asset:effect/0345.topaz_protection/barrier/add
