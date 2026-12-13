#> asset:artifact/1703.descent_stars/sneak/3.main
#
# 神器のメイン処理部
#
# @within function asset:artifact/1703.descent_stars/sneak/2.check_condition

#> Private
# @within function asset:artifact/1703.descent_stars/sneak/**
    #declare score_holder $1BB.Stars

# 基本的な使用時の処理(MP消費や使用回数の処理など)を行う
    function asset:artifact/common/use/offhand

# ここから先は神器側の効果の処理を書く

# 星の数 = バフのスタック数
    data modify storage api: Argument.ID set value 444
    function api:entity/mob/effect/get/from_id
    execute store result score $1BB.Stars Temporary run data get storage api: Return.Effect.Stack
    execute if score $1BB.Stars Temporary matches ..0 run scoreboard players set $1BB.Stars Temporary 1

# スタックをすべて消費する
    data modify storage api: Argument.ID set value 444
    function api:entity/mob/effect/remove/from_id
    function api:entity/mob/effect/reset

# 演出
    particle firework ~ ~2 ~ 0.4 0.4 0.4 0.05 6 normal @a
    playsound block.beacon.deactivate player @a ~ ~ ~ 1 1.8
    playsound entity.firework_rocket.launch player @a ~ ~ ~ 1 0.7

# 目線の先付近に星を召喚する
    execute anchored eyes positioned ^ ^ ^3 positioned ~ ~4 ~ run function asset:artifact/1703.descent_stars/sneak/star/

# 10tickのあいだ真下へ吹き飛ぶ
    data modify storage api: Argument.ID set value 445
    data modify storage api: Argument.Duration set value 10
    data modify storage api: Argument.FieldOverride.VectorY set value -0.5d
    function api:entity/mob/effect/give
    function api:entity/mob/effect/reset
    
# リセット
    scoreboard players reset $1BB.Stars Temporary
    data remove storage asset:temp 1BB
