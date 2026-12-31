#> asset:artifact/1704.decoration_whip/trigger/buff
#
#
#
# @within function asset:artifact/1704.decoration_whip/trigger/3.main

# 演出
    particle falling_dust cherry_planks ~ ~1 ~ 0.6 0.4 0.6 0 20 normal @a
    particle falling_dust pink_wool ~ ~1 ~ 0.6 0.4 0.6 0 20 normal @a
    particle wax_off ~ ~0.7 ~ 0 0 0 17 40 normal @a
    playsound ogg:random.levelup player @a ~ ~ ~ 0.7 1.7

# 回復
    data modify storage api: Argument.Heal set value 20d
    execute as @p[tag=this] run function api:heal/modifier
    function api:heal/
    function api:heal/reset

# バフ
    data modify storage api: Argument.ID set value 447
    data modify storage api: Argument.Duration set value 300
    data modify storage api: Argument.FieldOverride.Attack set value 0.1d
    data modify storage api: Argument.FieldOverride.ReceiveHeal set value 0.1d
    function api:entity/mob/effect/give
    function api:entity/mob/effect/reset
