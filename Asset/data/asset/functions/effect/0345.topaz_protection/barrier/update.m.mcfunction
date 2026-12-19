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
    #declare score_holder $Add

# バリア量取得
    data modify storage api: Argument.UUID set from storage asset:context this.UUID
    function api:entity/player/absorption/get

# 各値取得
    execute store result score $MaxBarrier Temporary run data get storage asset:context this.MaxBarrier 10
    execute store result score $CurrentBarrier Temporary run data get storage api: Return.Absorption.Amount 10
    $data modify storage asset:temp Temp.Add set value $(Add)
    execute store result score $Add Temporary run data get storage asset:temp Temp.Add 10

    #tellraw @a {"storage":"api:","nbt":"Return.Absorption"}

# 計算してフィールドに入れておく
    scoreboard players operation $CurrentBarrier Temporary += $Add Temporary
    scoreboard players operation $CurrentBarrier Temporary > $0 Const
    execute store result storage asset:context this.Barrier double 0.1 run scoreboard players operation $CurrentBarrier Temporary < $MaxBarrier Temporary

#
    tellraw @a {"storage":"asset:context","nbt":"this.Barrier"}
    tellraw @a {"score":{"name": "$CurrentBarrier","objective": "Temporary"}}
    $say Addは$(Add)

# リセット
    scoreboard players reset $MaxBarrier Temporary
    scoreboard players reset $CurrentBarrier Temporary
    scoreboard players reset $Add Temporary
    data remove storage asset:temp Temp

# バリアが0ならさようなら
    execute if data storage asset:context this{Barrier:0d} run data modify storage api: Argument.ID set value 345
    execute if data storage asset:context this{Barrier:0d} run function api:entity/mob/effect/remove/from_id
    execute if data storage asset:context this{Barrier:0d} run return run function api:entity/mob/effect/reset

# バリアを更新
    function asset:effect/0345.topaz_protection/barrier/remove
    function asset:effect/0345.topaz_protection/barrier/add
